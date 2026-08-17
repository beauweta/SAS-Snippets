/* mock HAVE dataset -- the original snippet reads a pre-existing WORK.HAVE
   with a character column TYPE; sample rows constructed to exercise the
   \w+ word-tokenization the script performs */
data have;
  length type $20;
  input type $ 1-20;
datalines;
red_apple123
blue-berry456
green#grape789
;
run;

data want;
if not prxId then prxId + prxParse("/\w+/");
set have;
start = 1; stop = length(type);
call prxnext(prxID, start, stop, type, position, length);
  do while (position > 0);
     newType = substr(type, position, length);
     output;
     call prxnext(prxID, start, stop, type, position, length);
  end;
drop prxId start stop position length;
rename newType=type;
run;

proc print data=want;
run;
