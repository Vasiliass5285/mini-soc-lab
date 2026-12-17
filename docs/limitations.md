# Limitations and Future Improvements

## Current limitations
- This is a small single-host learning lab, not an enterprise SOC.
- WSL service behavior can differ from a full Linux installation.
- Log locations and service names vary by distribution and configuration.
- A status check confirms reported state; it does not prove that every security
  control is correctly configured.
- The scripts display results but do not provide a dashboard, alert pipeline,
  long-term event storage, or centralized correlation.
- Reconnaissance results are limited to a small set of common TCP ports.

## Future improvements
- Add structured JSON output and timestamps.
- Add a local dashboard for health-check results.
- Add documented alert thresholds and benign test events.
- Add automated tests for script behavior.
- Forward logs to a dedicated, isolated monitoring VM.
