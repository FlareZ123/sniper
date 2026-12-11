#define main pack_main
#include "pack30.cpp"
#undef main
#include <sstream>
#include <numeric>
struct Stat {uint64_t total=0;array<uint64_t,7> degree{},chrom{};array<int,7> mine,maxe;Stat(){mine.fill(121);maxe.fill(-1);}};
U extra;
array<int,120> col;
int dmax;
uint64_t recs;
// Exact k-coloring via DSATUR, including label symmetry.
bool dsatur(U rem,int colors,int used){if(!rem)return true;recs++;int best=-1,bs=-1,bd=-1,forbidden=0;for(U x=rem;x;x&=x-1){int s=lo(x),mask=0;for(U y=bad[s]&extra&~rem;y;y&=y-1)mask|=1<<col[lo(y)];int n=pc(mask),d=pc(bad[s]&rem);if(n>=colors)return false;if(n>bs||(n==bs&&d>bd)){best=s;bs=n;bd=d;forbidden=mask;}}for(int c=0;c<min(colors,used+1);c++)if(!(forbidden>>c&1)){col[best]=c;if(dsatur(rem^(U(1)<<best),colors,max(used,c+1)))return true;}return false;}
int main(int argc,char**argv){setup();if(argc<3)return 2;for(int a=1;a<argc;a+=2){int k=atoi(argv[a]);ifstream f(argv[a+1]);assert(f);string line;Stat st;recs=0;ofstream eligible("closure-"+to_string(k)+"-le4.txt");assert(eligible);while(getline(f,line)){istringstream ss(line);int s;U cov=0,sel=0;while(ss>>s){assert(!(cov&view[s]));cov|=view[s];sel|=U(1)<<s;}assert(pc(sel)==k);extra=0;for(int s=0;s<120;s++)if(!(sel>>s&1)&&!(view[s]&~cov))extra|=U(1)<<s;int d=0;for(int v=0;v<100;v++)d=max(d,pc(rows[v]&extra));assert(d<=5);int chi=d;while(chi<=5&&!dsatur(extra,chi,0))chi++;if(chi<=4)eligible<<line<<"\n";st.total++;st.degree[d]++;st.chrom[chi]++;for(int q=chi;q<=6;q++){st.mine[q]=min(st.mine[q],pc(extra));st.maxe[q]=max(st.maxe[q],pc(extra));}}
cout<<"k="<<k<<" orbits="<<st.total<<" dsatur_nodes="<<recs<<"\n";for(int q=0;q<7;q++)cout<<q<<" deg="<<st.degree[q]<<" chi="<<st.chrom[q]<<" min_e_le="<<st.mine[q]<<" max_e_le="<<st.maxe[q]<<"\n";cout.flush();}}
