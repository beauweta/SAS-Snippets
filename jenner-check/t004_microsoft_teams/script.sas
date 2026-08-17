/* Write from SAS to Microsoft Teams */
/* See https://blogs.sas.com/content/sasdummy/2019/09/05/sas-microsoft-teams/ */
/* Adapted: the original PROC HTTP call posts this payload to a live,
   repo-specific Teams webhook URL. That URL is not reachable/reusable
   here, so this bundle keeps the real technique -- building the
   AdaptiveCard JSON payload via a TEMP fileref + PARMCARDS -- and reads
   it back instead of POSTing it, to keep the run self-contained. */

filename JSON temp;
options parmcards=JSON;
parmcards;
{"$schema": "http://adaptivecards.io/schemas/adaptive-card.json",
  "type": "AdaptiveCard",
  "version": "1.0",
  "summary": "Test message from SAS",
  "text": "This is a test. This message was sent from WNZL's SAS server."
}
;

data _null_;
  infile JSON;
  input;
  put _infile_;
run;
