from pystata import config
config.set_stata_path(r"C:\Program Files\Stata19\StataSE-64.exe")
print("Configured STATAEXE.")

import sys, os
print("Python:", sys.executable)
import pystata
print("pystata version:", getattr(pystata, "__version__", "unknown"))
print("STATAEXE env:", os.environ.get("STATAEXE"))
