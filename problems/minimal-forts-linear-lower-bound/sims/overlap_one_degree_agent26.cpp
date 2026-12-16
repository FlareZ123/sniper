#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using M=uint64_t;
int pc(M a){return __builtin_popcountll(a);}int bit(M a){return __builtin_ctzll(a);}M one(int i){return 1ULL<<i;}
struct G{int n;vector<M> unit,pos;G(int n):n(n),unit(n),pos(n){}M all()const{return one(n)-1;}void edge(int i,int j,int w){if(w){pos[i]|=one(j);pos[j]|=one(i);}else{pos[i]&=~one(j);pos[j]&=~one(i);}if(w==1){unit[i]|=one(j);unit[j]|=one(i);}else{unit[i]&=~one(j);unit[j]&=~one(i);}}};
bool fort(const G&g,M F){if(!F)return false;for(M x=g.all()^F;x;x&=x-1){int v=bit(x);M q=g.pos[v]&F;if(pc(q)==1&&(q&g.unit[v]))return false;}return true;}
vector<M> forts(const G&g){vector<M>f;for(M x=1;x<=g.all();x++){bool ok=true;for(M y:f)if((x&y)==y){ok=false;break;}if(ok&&fort(g,x))f.push_back(x);}return f;}
M close(const G&g,M s){while(true){M newv=0;for(M x=s;x;x&=x-1){int v=bit(x);M q=g.pos[v]&~s;if(pc(q)==1&&(q&g.unit[v]))newv|=q;}if(!newv)return s;s|=newv;}}
int Z(const G&g){int z=g.n;for(M s=0;s<=g.all();s++)if(pc(s)<z&&close(g,s)==g.all())z=pc(s);return z;}
G induced(const G&g,M keep){G h(pc(keep));vector<int>vs;for(M x=keep;x;x&=x-1)vs.push_back(bit(x));for(int i=0;i<h.n;i++)for(int j=0;j<i;j++){int w=(g.unit[vs[i]]&one(vs[j]))?1:(g.pos[vs[i]]&one(vs[j]))?2:0;h.edge(i,j,w);}return h;}
M project(M x,M keep){M ans=0;int i=0;for(M k=keep;k;k&=k-1,i++)if(x&one(bit(k)))ans|=one(i);return ans;}
long long tested=0,eligible=0,ones=0,sharp=0,states=0,pairs=0;
void check(const G&g,bool allstates=true){tested++;for(M x:g.unit)if(pc(x)<3)return;eligible++;auto f=forts(g);if(f.size()>size_t(g.n))return;int z=Z(g);if(int(f.size())!=z+1)return;ones++;assert(int(f.size())>=4);vector<M>tri,rest;for(M x:f){bool overlap=false;for(M y:f)if(x!=y&&(x&y))overlap=true;(overlap?tri:rest).push_back(x);}assert(tri.size()==3);array<M,3>R={tri[0]&tri[1],tri[0]&tri[2],tri[1]&tri[2]};sort(R.begin(),R.end(),[](M a,M b){return pc(a)<pc(b);});assert(pc(R[0])==1&&pc(R[1])==1&&R[2]);assert(!(R[0]&R[1])&&!(R[0]&R[2])&&!(R[1]&R[2]));M U=R[0]|R[1]|R[2];assert((tri[0]|tri[1]|tri[2])==U);M del=U;vector<M>pairF;for(M c=R[2];c;c&=c-1){M K=R[0]|R[1]|one(bit(c));int found=0;for(M D:rest)if(pc(D)==2){int x=bit(D),y=bit(D&(D-1));if(g.unit[x]==K&&g.unit[y]==K){assert(!(del&D));del|=D;pairF.push_back(D);found++;pairs++;}}assert(found==1);}M keep=g.all()^del;G h=induced(g,keep);auto hf=forts(h);vector<M>expected;for(M D:rest)if(!(D&del))expected.push_back(project(D,keep));else assert(find(pairF.begin(),pairF.end(),D)!=pairF.end());sort(expected.begin(),expected.end());assert(hf==expected);assert(Z(h)==int(hf.size()));assert(g.n<=3*int(f.size())-7);if(g.n==3*int(f.size())-7)sharp++;
 if(allstates){vector<char>vis(one(g.n));vector<M>q;for(M s=0;s<=g.all();s++)if(pc(s)==z&&close(g,s)==g.all()){assert(all_of(f.begin(),f.end(),[&](M F){return bool(s&F);}));vis[s]=1;q.push_back(s);}for(size_t i=0;i<q.size();i++){M s=q[i];states++;for(M b=s;b;b&=b-1){int v=bit(b);M t=g.pos[v]&~s;if(pc(t)!=1||!(t&g.unit[v]))continue;assert(!(del&one(v))||!(keep&t));M u=s|t;if(!vis[u]){vis[u]=1;q.push_back(u);}}}}
}
void enumerate(int n,int weights){G g(n);vector<pair<int,int>>edges;for(int i=0;i<n;i++)for(int j=0;j<i;j++)edges.push_back({i,j});vector<int>remaining(n,n-1),deg(n);auto rec=[&](auto&&self,int k)->void{if(k==int(edges.size())){check(g);return;}auto [i,j]=edges[k];remaining[i]--;remaining[j]--;for(int w=0;w<weights;w++){g.edge(i,j,w);deg[i]+=(w==1);deg[j]+=(w==1);if(deg[i]+remaining[i]>=3&&deg[j]+remaining[j]>=3)self(self,k+1);deg[i]-=(w==1);deg[j]-=(w==1);}remaining[i]++;remaining[j]++;};rec(rec,0);cout<<"n="<<n<<" weights="<<weights<<" tested="<<tested<<" eligible="<<eligible<<" excess1="<<ones<<" sharp="<<sharp<<" states="<<states<<" triplepairs="<<pairs<<endl;}
G gadget(int c){G g(3*c+2);g.edge(0,1,1);for(int i=0;i<c;i++){int v=2+i,x=2+c+2*i,y=x+1;g.edge(0,v,1);g.edge(1,v,1);for(int a:{0,1,v}){g.edge(a,x,1);g.edge(a,y,1);}}return g;}
int main(){for(int n=4;n<=7;n++)enumerate(n,2);for(int n=4;n<=6;n++)enumerate(n,3);for(int c=1;c<=5;c++){auto g=gadget(c);auto f=forts(g);assert(f.size()==size_t(c+3));assert(Z(g)==c+2);check(g,c<=3);cout<<"sharp gadget "<<c<<" PASS"<<endl;}cout<<"PASS tested="<<tested<<" excess1="<<ones<<" sharp="<<sharp<<" states="<<states<<" triplepairs="<<pairs<<endl;}
