#include <bits/stdc++.h>
using namespace std;
using W=uint16_t;
using P=vector<W>;
const W FULL=0xfff;
const int E=0xc; // empty label: no used colors, vacuous guarantee both
int sh(int i){return 4*i;} int get(W x,int i){return (x>>sh(i))&15;} W setl(W x,int i,int y){return (x&~(15<<sh(i)))|(y<<sh(i));}
W leaf(int i,int c,bool closed){W w=0xccc;return setl(w,i,c|(closed?(c<<2):0));}
P prune(P a){sort(a.begin(),a.end(),[](W x,W y){int a=__builtin_popcount(x),b=__builtin_popcount(y);return a==b?x<y:a>b;});a.erase(unique(a.begin(),a.end()),a.end());P b;for(W x:a){bool bad=false;for(W y:b)if((x&y)==x){bad=true;break;}if(!bad)b.push_back(x);}sort(b.begin(),b.end());return b;}
P combine(const P&a,const P&b){P c; c.reserve(a.size()*b.size());for(W x:a)for(W y:b)c.push_back(((x|y)&0x333)|((x&y)&0xccc));return prune(move(c));}
P join(const P&a,int i,int j){P b;for(W x:a){int y=get(x,i),z=get(x,j);b.push_back(setl(setl(x,i,y|((z&3)<<2)),j,z|((y&3)<<2)));}return prune(move(b));}
P relabel(const P&a,int i,int j){P b;for(W x:a){int y=get(x,i),z=get(x,j);b.push_back(setl(setl(x,j,((y|z)&3)|((y&z)&12)),i,E));}return prune(move(b));}
const vector<array<int,3>> perms={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
P permute(const P&a,int k){if(k==0)return a;P b;auto p=perms[k];for(W x:a){W y=0;for(int i=0;i<3;i++)y|=get(x,i)<<sh(p[i]);b.push_back(y);}sort(b.begin(),b.end());return b;}
P canonical(const P&a){P b=a;for(int k=1;k<6;k++){P c=permute(a,k);if(c<b)b=move(c);}return b;}
struct Hash{size_t operator()(const P&a)const{size_t h=a.size();for(W x:a)h=h*100003+x;return h;}};
int main(int argc,char**argv){bool closed=argc>1&&string(argv[1])=="closed";int limit=argc>2?atoi(argv[2]):10000;vector<P> ps;unordered_map<P,int,Hash> seen;auto add=[&](P a){a=canonical(a);if(seen.emplace(a,ps.size()).second)ps.push_back(move(a));};add({leaf(0,1,closed),leaf(0,2,closed)});for(size_t i=0;i<ps.size();i++){P a=ps[i];for(int j=0;j<3;j++)for(int k=0;k<3;k++)if(j!=k){add(join(a,j,k));add(relabel(a,j,k));}for(size_t j=0;j<=i;j++){P b=ps[j];for(int k=0;k<6;k++)add(combine(a,permute(b,k)));if(ps.size()>size_t(limit)){cerr<<"limit "<<ps.size()<<" at "<<i<<","<<j<<"\n";return 0;}}if(i%100==0)cerr<<i<<"/"<<ps.size()<<" max="<<a.size()<<"\n";}cerr<<"CLOSED "<<ps.size()<<"\n";}
