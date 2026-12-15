import sys
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path[:0]=[str(here),str(here.parent/"agent49"),str(here.parent/"agent132")]
import spectral_full49,spectral_pair33
spectral_full49.signed_bound=spectral_pair33.signed_bound
import run_marked_spectral49
if __name__=="__main__":run_marked_spectral49.main()
