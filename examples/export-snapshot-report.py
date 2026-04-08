import json, datetime
report = {'generatedAt': datetime.datetime.utcnow().isoformat()+'Z', 'snapshots': []}
print(json.dumps(report, indent=2))
