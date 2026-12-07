#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <chrono>
#include <cstdlib>
using namespace std;
constexpr int Q=16,VS=4096,VM=4095,MS=1<<24,DIM=14;
int mul[Q][Q],iv[Q],sc[Q][VS],proj[VS],alpha=2,delta,gamma;
int8_t *rr;
vector<int> H, reps;
int orbitOf[Q],uOf[Q];
int pairM(int x,int y){return x|(y<<12);} 
int plane(int t,int v){int a=t&15,b=(t>>4)&15,c=t>>8,x=v&15,y=(v>>4)&15,z=v>>8;return proj[(mul[b][z]^mul[c][y])|((mul[c][x]^mul[a][z])<<4)|((mul[a][y]^mul[b][x])<<8)];}
struct Coeff {int p,q,r,s;};
vector<Coeff> basisC[4], invC[4];
int apply(const Coeff &c,int t,int v){return pairM(sc[c.p][t]^sc[c.q][v],sc[c.r][t]^sc[c.s][v]);}
struct Space {array<int,24> b{};int dim=0;vector<int> span{0};
 bool add(int x,bool grow=true){int orig=x;while(x){int j=31-__builtin_clz((unsigned)x);if(b[j])x^=b[j];else{b[j]=x;dim++;if(grow){int n=span.size();span.reserve(2*n);for(int i=0;i<n;++i)span.push_back(span[i]^orig);}return true;}}return false;}
 bool contains(int x) const {while(x){int j=31-__builtin_clz((unsigned)x);if(!b[j])return false;x^=b[j];}return true;}
};
struct Assign {array<int,4> t{},v{},pl{};array<array<int,3>,Q> ex{};array<int,VS> owner{};int depth=0;int soc=0;Assign(){owner.fill(-1);}
 bool push(int c,int tt,int vv){if(!tt||!vv||proj[tt]==proj[vv])return false;int p=plane(tt,vv);for(int i=0;i<c;i++)if(pl[i]==p)return false;
  for(int u:H){int a=reps[c]^u,x=tt^sc[u][vv];if(!x||owner[proj[x]]>=0)return false;}
  t[c]=tt;v[c]=vv;pl[c]=p;for(int u:H){int a=reps[c]^u,x=tt^sc[u][vv];owner[proj[x]]=c;ex[a]={x,sc[alpha][tt^sc[u^delta][vv]],sc[alpha^1][tt^sc[u^gamma][vv]]};}depth=c+1;return true;
 }
 void pop(int c){for(int u:H)owner[proj[t[c]^sc[u][v[c]]]]=-1;t[c]=v[c]=pl[c]=0;depth=c;}
 bool match(int a,int x)const {return x==ex[a][0]||x==ex[a][1]||x==ex[a][2];}
};
struct R1 {int a,x;};
struct Check {array<vector<R1>,4> future;vector<int> socle;};
// For an unknown orbit, possible head generator labels of a rank-one matrix.
array<int,3> labels(int a,int x){return {pairM(a,x),pairM(a^delta,sc[iv[alpha]][x]),pairM(a^gamma,sc[iv[alpha^1]][x])};}
// pairM(a,x) encodes slope in low 12 bits and generator t in high 12 bits.
int seenStamp[VS],seenOwner[VS],seenN[VS],seenOpts[VS][3],seq=0;
bool validate(const Space &S,const Assign &A,Check &out){
 if(S.dim>DIM)return false;
 ++seq;int counts[Q+1]={};int socProj=0;
 for(int m:S.span){int a=rr[m];if(a<0)continue;int x=m&VM,y=m>>12;
  if(++counts[a]>3)return false;
  if(a==Q){int p=proj[y];if(A.owner[p]>=0)return false;if(socProj&&socProj!=p)return false;socProj=p;out.socle.push_back(y);
   if(A.soc && y!=A.soc&&y!=sc[alpha][A.soc]&&y!=sc[alpha^1][A.soc])return false;
   if(seenStamp[p]==seq&&seenOwner[p]!=4)return false;seenStamp[p]=seq;seenOwner[p]=4;continue;}
  int c=orbitOf[a],p=proj[x];
  if(c<A.depth){if(!A.match(a,x))return false;continue;}
  if(A.owner[p]>=0)return false;
  if(seenStamp[p]==seq){if(seenOwner[p]!=c)return false;auto lab=labels(a,x);int j=0;for(int i=0;i<seenN[p];i++)if(find(lab.begin(),lab.end(),seenOpts[p][i])!=lab.end())seenOpts[p][j++]=seenOpts[p][i];seenN[p]=j;if(!j)return false;}
  else{seenStamp[p]=seq;seenOwner[p]=c;auto lab=labels(a,x);copy(lab.begin(),lab.end(),seenOpts[p]);seenN[p]=3;}
  // Two rank-one matrices at same row direction may not have same column line.
  for(const auto &z:out.future[c])if(z.a==a&&proj[z.x]==p)return false;
  out.future[c].push_back({a,x});
 }
 if(!out.socle.empty()){
  bool ok=false;int y=out.socle[0];for(int w:{y,sc[iv[alpha]][y],sc[iv[alpha^1]][y]}){bool yes=true;for(int z:out.socle)if(z!=w&&z!=sc[alpha][w]&&z!=sc[alpha^1][w])yes=false;if(yes)ok=true;}if(!ok)return false;
 }
 return true;
}
uint64_t nodes[5]={},raw[5]={},passed[5]={},dimReject[5]={},rankReject[5]={},sols=0;
chrono::steady_clock::time_point start;
void report(){cerr<<"elapsed "<<chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count()<<"s ";for(int i=1;i<=4;i++)cerr<<"d"<<i<<" n="<<nodes[i]<<" raw="<<raw[i]<<" pass="<<passed[i]<<" dim="<<dimReject[i]<<" rank="<<rankReject[i]<<"; ";cerr<<"sol="<<sols<<"\n";}
vector<uint32_t> candidates(int c,const Space &S,const Check &ck){vector<uint32_t> out;const auto &f=ck.future[c];
 if(!f.empty()){
  auto p=labels(f[0].a,f[0].x);int j=-1;for(int i=1;i<(int)f.size();i++)if(proj[f[i].x]!=proj[f[0].x]){j=i;break;}
  if(j>=0){auto q=labels(f[j].a,f[j].x);for(int a:p)for(int b:q){int u=(a&VM)^reps[c],v=(b&VM)^reps[c];if(u==v)continue;int V=sc[iv[u^v]][(a>>12)^(b>>12)];int T=(a>>12)^sc[u][V];out.push_back(pairM(T,V));}}
  else for(int a:p){int u=(a&VM)^reps[c],x=a>>12;for(int V=1;V<VS;V++)out.push_back(pairM(x^sc[u][V],V));}
 }else{
  out.reserve(S.span.size()*invC[c].size());for(int m:S.span){if(!m||rr[m]>=0)continue;int x=m&VM,y=m>>12;for(const auto &a:invC[c])out.push_back(pairM(sc[a.p][x]^sc[a.q][y],sc[a.r][x]^sc[a.s][y]));}
 }
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;
}
void search(int c,const Space &S,Assign &A,const Check &ck){
 ++nodes[c];if(c==4){vector<int> ws;if(!ck.socle.empty()){int y=ck.socle.front();ws={y,sc[iv[alpha]][y],sc[iv[alpha^1]][y]};}else if(S.dim<=DIM-2){for(int w=1;w<VS;w++)ws.push_back(w);}else return;
  for(int w:ws){if(A.owner[proj[w]]>=0)continue;Space T=S;T.add(pairM(0,w));T.add(pairM(0,sc[alpha][w]));if(T.dim>DIM)continue;A.soc=w;Check d;if(validate(T,A,d)){++sols;cout<<"LOCAL SURVIVOR dim="<<T.dim<<" soc="<<w;for(int i=0;i<4;i++)cout<<" t"<<i<<"="<<A.t[i]<<" v"<<i<<"="<<A.v[i];cout<<"\n";report();exit(0);}A.soc=0;}
  return;
 }
 vector<uint32_t> cand;
 if(c==1){for(int v=1;v<VS;v++)if(proj[v]!=proj[256])cand.push_back(pairM(256,v));for(int t=1;t<256;t++)cand.push_back(pairM(t,256));}
 else cand=candidates(c,S,ck);
 raw[c]+=cand.size();
 for(uint32_t key:cand){int t=key&VM,v=key>>12;if(!A.push(c,t,v))continue;bool ok=true;for(auto z:ck.future[c])if(!A.match(z.a,z.x)){ok=false;break;}if(!ok){A.pop(c);continue;}
  // Cheap dimension test before materializing the span.
  Space T;T.b=S.b;T.dim=S.dim;vector<int> add;
  for(auto a:basisC[c]){int g=apply(a,t,v);if(T.add(g,false))add.push_back(g);}if(T.dim>DIM){++dimReject[c];A.pop(c);continue;}
  T.span=S.span;T.span.reserve(1<<T.dim);for(int g:add){int n=T.span.size();for(int i=0;i<n;i++)T.span.push_back(T.span[i]^g);}
  Check d;if(!validate(T,A,d)){++rankReject[c];A.pop(c);continue;}
  ++passed[c];search(c+1,T,A,d);A.pop(c);
  if(c==1&&passed[c]%100==0)report();
 }
}
int main(int argc,char**argv){if(argc>1)alpha=atoi(argv[1]);
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=19;}mul[a][b]=z;if(z==1)iv[a]=b;}
 for(int a=0;a<Q;a++)for(int v=0;v<VS;v++)sc[a][v]=mul[a][v&15]|(mul[a][(v>>4)&15]<<4)|(mul[a][v>>8]<<8);
 for(int v=1;v<VS;v++)proj[v]=sc[iv[(v&15)?v&15:((v>>4)&15)?(v>>4)&15:v>>8]][v];
 rr=new int8_t[MS];fill(rr,rr+MS,-1);for(int x=1;x<VS;x++){for(int a=0;a<Q;a++)rr[pairM(x,sc[a][x])]=a;rr[pairM(0,x)]=Q;}
 delta=iv[alpha];gamma=iv[alpha^1];H={0,delta,gamma,delta^gamma};fill(orbitOf,orbitOf+Q,-1);for(int a=0;a<Q;a++)if(orbitOf[a]<0){int c=reps.size();reps.push_back(a);for(int u:H){orbitOf[a^u]=c;uOf[a^u]=u;}}
 for(int c=0;c<4;c++){Space S;for(int u:H){int a=reps[c]^u;Coeff p={1,u,a,mul[a][u]},q={alpha,mul[alpha][u],mul[alpha][a]^1,mul[mul[alpha][a]^1][u]};for(auto b:{p,q}){int m=b.p|(b.q<<4)|(b.r<<8)|(b.s<<12);if(S.add(m))basisC[c].push_back(b);}}
  if(S.dim!=5){cerr<<"wrong orbit dim\n";return 1;}for(int m:S.span){int p=m&15,q=(m>>4)&15,r=(m>>8)&15,s=m>>12,det=mul[p][s]^mul[q][r];if(det)invC[c].push_back({mul[iv[det]][s],mul[iv[det]][q],mul[iv[det]][r],mul[iv[det]][p]});}if(invC[c].size()!=19){cerr<<"wrong rank2 count\n";return 1;}}
 cerr<<"alpha="<<alpha<<" H=";for(int u:H)cerr<<u<<",";cerr<<" reps=";for(int a:reps)cerr<<a<<",";cerr<<"\n";
 start=chrono::steady_clock::now();Assign A;if(!A.push(0,1,16))return 1;Space S;for(auto a:basisC[0])S.add(apply(a,1,16));Check ck;if(!validate(S,A,ck))return 1;
 search(1,S,A,ck);report();cout<<"EXHAUSTED local carrier search, no survivors\n";
}
