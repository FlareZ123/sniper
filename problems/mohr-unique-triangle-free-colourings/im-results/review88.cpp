#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Graph=array<Mask,12>;
using P=array<int,4>;
int bit(int x){return 1<<x;}
int pc(unsigned x){return __builtin_popcount(x);}
int col(Mask m,int j){int s=0;for(int i=0;i<4;i++)if(m&bit(4*i+j))s|=bit(i);return s;}
int row(Mask m,int i){return (m>>(4*i))&15;}
Mask fromcols(array<int,4> c){Mask m=0;for(int j=0;j<4;j++)for(int i=0;i<4;i++)if(c[j]&bit(i))m|=bit(4*i+j);return m;}
bool pairconn(Mask m){int a=1,b=0;for(int t=0;t<8;t++){for(int i=0;i<4;i++)if(a&bit(i))b|=row(m,i);for(int j=0;j<4;j++)if(b&bit(j))a|=col(m,j);}return a==15&&b==15;}
bool valid(Mask m){for(int i=0;i<4;i++)if(row(m,i)==0||row(m,i)==15||col(m,i)==0||col(m,i)==15)return false;return pairconn(m);}
bool sortedcols(Mask m){for(int j=1;j<4;j++)if(col(m,j-1)>col(m,j))return false;return true;}
Mask norm(Mask m){P p={0,1,2,3};Mask best=65535;do{array<int,4> c={};for(int j=0;j<4;j++)for(int i=0;i<4;i++)if(m&bit(4*p[i]+j))c[j]|=bit(i);sort(c.begin(),c.end());best=min(best,fromcols(c));}while(next_permutation(p.begin(),p.end()));return best;}
void add(Graph &g,int x,int y){g[x]|=bit(y);g[y]|=bit(x);}
Graph graph(Mask ab,Mask ac,Mask bc){Graph g={};for(int i=0;i<4;i++)for(int j=0;j<4;j++){if(ab&bit(4*i+j))add(g,i,j+4);if(ac&bit(4*i+j))add(g,i,j+8);if(bc&bit(4*i+j))add(g,i+4,j+8);}return g;}
Mask allowed(Mask ab,Mask ac){Mask m=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(!(col(ab,i)&col(ac,j)))m|=bit(4*i+j);return m;}
bool threepaths(const Graph &g){for(int b=0;b<12;b+=4)for(int a=b;a<b+4;a++)for(int d=a+1;d<b+4;d++){int s=0;for(int x=0;x<12;x++)if(g[a]&bit(x))s|=g[x];if(!(s&g[d]))return false;}return true;}
// All alternative proper colorings with color(0)=0. Dynamic MRV.
bool alt(const Graph&g,array<int,12>&c,int done){if(done==12){for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)if((c[i]==c[j])!=(i/4==j/4))return true;return false;}int v=-1,avail=0,best=4;for(int i=0;i<12;i++)if(c[i]<0){int a=7;for(int j=0;j<12;j++)if(c[j]>=0&&(g[i]&bit(j)))a&=~bit(c[j]);int n=pc(a);if(!n)return false;if(n<best){v=i;avail=a;best=n;}}for(int q=0;q<3;q++)if(avail&bit(q)){c[v]=q;if(alt(g,c,done+1)){c[v]=-1;return true;}c[v]=-1;}return false;}
bool unique(const Graph&g){array<int,12> c;c.fill(-1);c[0]=0;return !alt(g,c,1);}
int edgecount(const Graph&g){int n=0;for(auto a:g)n+=pc(a);return n/2;}
// General graph isomorphism, independent of unique color classes.
bool isoRec(const Graph&a,const Graph&b,array<int,12>&p,int used,int depth){if(depth==12)return true;int v=-1,mask=0,best=13;for(int i=0;i<12;i++)if(p[i]<0){int m=0;for(int j=0;j<12;j++)if(!(used&bit(j))&&pc(a[i])==pc(b[j])){bool ok=true;for(int k=0;k<12;k++)if(p[k]>=0&&bool(a[i]&bit(k))!=bool(b[j]&bit(p[k]))){ok=false;break;}if(ok)m|=bit(j);}int n=pc(m);if(!n)return false;if(n<best){v=i;mask=m;best=n;}}for(int j=0;j<12;j++)if(mask&bit(j)){p[v]=j;if(isoRec(a,b,p,used|bit(j),depth+1)){p[v]=-1;return true;}p[v]=-1;}return false;}
bool iso(const Graph&a,const Graph&b){if(edgecount(a)!=edgecount(b))return false;array<int,12> p;p.fill(-1);return isoRec(a,b,p,0,0);}
int main(){vector<Mask> abases,acases;for(unsigned m=0;m<65536;m++)if(valid(m)&&sortedcols(m)){acases.push_back(m);if(norm(m)==m)abases.push_back(m);}cout<<"AB "<<abases.size()<<" AC "<<acases.size()<<"\n";
 vector<Graph> reps;uint64_t total=0,connected=0,paths=0,usaturated=0,subs=0,subconn=0,subpaths=0,usubs=0;map<int,int> counts;for(auto ab:abases)for(auto ac:acases){total++;Mask top=allowed(ab,ac);if(!pairconn(top))continue;connected++;auto G=graph(ab,ac,top);if(!threepaths(G))continue;paths++;if(!unique(G))continue;usaturated++;for(unsigned bc=top;;bc=(bc-1)&top){subs++;if(pairconn(bc)){subconn++;auto H=graph(ab,ac,bc);if(threepaths(H)){subpaths++;if(unique(H)){cout<<"SURV "<<ab<<" "<<ac<<" "<<bc<<"\n";usubs++;counts[edgecount(H)]++;if(none_of(reps.begin(),reps.end(),[&](const Graph&R){return iso(H,R);})){reps.push_back(H);cout<<"REP "<<ab<<" "<<ac<<" "<<bc<<" edges "<<edgecount(H)<<"\n";}}}}if(bc==0)break;}}
 cout<<"pairs "<<total<<" BCconn "<<connected<<" path "<<paths<<" uniqueBCmax "<<usaturated<<" submasks "<<subs<<" subconn "<<subconn<<" subpaths "<<subpaths<<" uniques "<<usubs<<" classes "<<reps.size()<<"\n";for(auto [e,n]:counts)cout<<e<<":"<<n<<" ";cout<<"\n";
 // independently transcribed figure, labels top 0,1,2,3; middle upper 4,5; lower 6,7; bottom 8,9,10,11.
 Graph F={};for(auto [x,y]:vector<pair<int,int>>{{0,1},{1,2},{2,3},{0,3},{0,8},{8,9},{9,10},{10,11},{8,11},{4,6},{5,7},{8,4},{4,1},{6,9},{9,2},{2,5},{5,11},{7,3},{7,10},{1,10},{4,7},{6,5}})add(F,x,y);
 set<int> matches;for(int t=0;t<3;t++){auto H=F;if(t==1)add(H,0,6);if(t==2)add(H,3,6);int cnt=0;for(int i=0;i<(int)reps.size();i++)if(iso(H,reps[i])){cnt++;matches.insert(i);cout<<"figure "<<t<<" rep "<<i<<"\n";}assert(cnt==1);}assert(reps.size()==3&&matches.size()==3);cout<<"PASS\n";
}
