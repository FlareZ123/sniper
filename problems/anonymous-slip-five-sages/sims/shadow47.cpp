// Exact packing-shadow census, reusing A30's exhaustive packing enumeration.
#define main pack30_main
#include "pack30.cpp"
#undef main
#include <bitset>
#include <numeric>
#include <tuple>
#include <unordered_map>
#include <iomanip>
using H=array<int,6>;
const U allv=(U(1)<<100)-1, alls=(U(1)<<120)-1;
uint64_t zcensus[7]={},bipCount=0,triCount=0; int minExtra=120,maxExtra=0;
struct Shadow{int star=7,chi=7;U split=0;};
map<H,Shadow> shadows;
// Distinct extra seats have a graph edge iff they share at least one view.
// This helper computes *all* two-colour class sizes, using component flips.
U bipartitions(U extra){U left=extra,dp=1;while(left){U a=U(1)<<lo(left),b=0,front=a;left&=~a;while(front){int s=lo(front);front&=front-1;U nn=bad[s]&extra&~(U(1)<<s);U own=(a>>s&1)?a:b;if(nn&own)return 0;U add=nn&left;left&=~add;front|=add;if(a>>s&1)b|=add;else a|=add;}dp=(dp<<pc(a))|(dp<<pc(b));}return dp;}
// Exact DSATUR decision (not a heuristic verdict), with color symmetry.
uint64_t triNodes=0;
bool tricolor(U rest,array<U,3> cls,int used=0){triNodes++;if(!rest)return true;int best=-1,mask=0,sat=-1,deg=-1;for(U x=rest;x;x&=x-1){int s=lo(x),m=0;for(int c=0;c<used;c++)if(bad[s]&cls[c])m|=1<<c;int a=__builtin_popcount((unsigned)m),d=pc(bad[s]&rest);if(a==3)return false;if(a>sat||(a==sat&&d>deg)){best=s;mask=m;sat=a;deg=d;}}U bit=U(1)<<best;for(int c=0;c<min(used+1,3);c++)if(!(mask>>c&1)){cls[c]|=bit;if(tricolor(rest^bit,cls,max(used,c+1)))return true;cls[c]^=bit;}return false;}
FILE* packs=nullptr; int maxZ=4;
void examine(U sel){if(!canonical(sel))return;reps++;U cov=0;for(int s:chosen)cov|=view[s];assert(pc(cov)==5*target);U extra=0,zero=0;H h{};for(int s=0;s<120;s++){int a=pc(view[s]&~cov);h[a]++;if(!a){zero|=U(1)<<s;if(!(sel>>s&1))extra|=U(1)<<s;}}
 int star=0;for(U x=cov;x;x&=x-1)star=max(star,pc(rows[lo(x)]&zero));assert(star>=1&&star<=6);zcensus[star]++;minExtra=min(minExtra,pc(extra));maxExtra=max(maxExtra,pc(extra));
 if(packs){for(int s:chosen)fprintf(packs,"%d ",s);fputc('\n',packs);}
 Shadow& z=shadows[h];z.star=min(z.star,star);if(star>maxZ)return;
 U b=bipartitions(extra);if(b){bipCount++;z.split|=b;z.chi=min(z.chi,extra?((b&1)?2:3):1);return;} // chi counts anchor plus other colors
 if(star<=4&&tricolor(extra,{})){triCount++;z.chi=min(z.chi,4);}
}
int main(int argc,char**argv){assert(argc==3||argc==4);setup();target=atoi(argv[1]);maxZ=target==16?5:4;ofstream out(argv[2]);assert(out);if(argc==4){packs=fopen(argv[3],"w");assert(packs);}visitor=examine;start=chrono::steady_clock::now();chosen={0};dfs(alls&~bad[0],allv&~view[0],1);assert(!halted);if(packs)fclose(packs);for(auto [h,s]:shadows){for(int x:h)out<<x<<' ';out<<s.star<<' '<<s.chi<<' '<<(uint64_t)(s.split>>64)<<' '<<(uint64_t)s.split<<'\n';}cout<<"k="<<target<<" anchor="<<sol<<" canonical="<<reps<<" nodes="<<nodes<<" spectra="<<shadows.size()<<" extras_range="<<minExtra<<","<<maxExtra<<" bip="<<bipCount<<" tri_only="<<triCount<<" tri_nodes="<<triNodes<<"\n";for(int z=1;z<=6;z++)cout<<"star "<<z<<" "<<zcensus[z]<<"\n";}
