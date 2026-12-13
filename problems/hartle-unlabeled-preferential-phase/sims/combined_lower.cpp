// Reuses Agent 5's exact frozen two-tile certificate without modifying it.
#define main prior_main
#include "OrbitTile128.cpp"
#undef main
#define COMBINED
namespace triple {
#include "triple_lower.cpp"
}
U total(U l,U h){return bound(l,h)+triple::third(l,h);}
bool cover3(U l,U h,Stat& st){++st.calls;const U z=total(l,h);if(z>Q){++st.n;st.minmargin=std::min(st.minmargin,z-Q);st.minwidth=std::min(st.minwidth,h-l);return true;}if(h-l<=1){std::cerr<<"UNCERTIFIED ["<<l<<","<<h<<"] scaled lower="<<z<<"\n";return false;}U m=l+(h-l)/2;return cover3(l,m,st)&&cover3(m,h,st);}
int main(int argc,char**argv){init();U lo=argc>1?std::strtoull(argv[1],nullptr,10):305000,hi=325000;assert(lo>=2*D&&lo<=hi);std::cout<<"endpoint="<<total(lo,lo)<<std::endl;Stat st;if(!cover3(lo,hi,st))return 1;std::cout<<"CERTIFIED a in ["<<lo<<"/"<<D<<","<<hi<<"/"<<D<<"] accepted="<<st.n<<" evaluations="<<st.calls<<" minimum_margin_scaled="<<st.minmargin<<" minimum_width="<<st.minwidth<<"/"<<D<<"\n";}
