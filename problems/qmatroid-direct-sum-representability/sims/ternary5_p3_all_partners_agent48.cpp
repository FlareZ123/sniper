#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <omp.h>
#include <vector>
using namespace std;
constexpr int K=177147,G=88573,N=19683,W=(N+63)/64,Q=1093,V=(Q+63)/64,O=7381;
int orbit[G]; vector<array<int,12>> members;
int p[14],neg[K],deg[K],mon[K],qi[K];uint16_t lsum[243][243],hsum[729][729];
inline int add(int a,int b){return lsum[a%243][b%243]+243*hsum[a/243][b/243];}
// fixed irreducible polynomial, exact trial division; alpha reps are all field elements.
int modulusLow; int xmul[K],logg[K],expn[G];
int rem(int a,int b){while(a&&deg[a]>=deg[b]){int k=deg[a]-deg[b],t=b*p[k];if(deg[a]>=11){abort();}a=add(a,deg[a]>=0 && a/p[deg[a]]==t/p[deg[t]]?neg[t]:t);}return a;}
int mulslow(int a,int b){int z=0;while(b){int d=b%3;if(d)z=add(z,d==1?a:neg[a]);b/=3;a=xmul[a];}return z;}
int mul(int a,int b){if(!a||!b)return 0;int x=logg[a]+logg[b];if(x>=G)x-=G;return expn[x];} // projective representative only
int logdiff(int a,int b){int z=a-b;return z<0?z+G:z;}
int logsum(int a,int b){int z=a+b;return z>=G?z-G:z;}
void init(){p[0]=1;for(int i=1;i<14;i++)p[i]=3*p[i-1];deg[0]=-1;for(int a=1;a<K;a++){int h=a/3;neg[a]=3*neg[h]+(3-a%3)%3;deg[a]=deg[h]+1;mon[a]=a/p[deg[a]]==1?a:neg[a];}
 for(int a=0;a<243;a++)for(int b=0;b<243;b++){int v=a,w=b;for(int j=0;j<5;j++){lsum[a][b]+=p[j]*((v+w)%3);v/=3;w/=3;}}
 for(int a=0;a<729;a++)for(int b=0;b<729;b++){int v=a,w=b;for(int j=0;j<6;j++){hsum[a][b]+=p[j]*((v+w)%3);v/=3;w/=3;}}
 // Find irreducible f=X^11+low, direct division with monic divisors degree<=5.
 auto irreducible=[](int low){for(int d=1;d<=5;d++)for(int b=p[d];b<2*p[d];b++){int r=low; // reduce X^11+low by b; first cancel top, then repeated mod
   int top=b-p[d];r=add(r,neg[top*p[11-d]]); // r degree <=10
   if(rem(r,b)==0)return false;
 }return true;};
 for(int low=1;low<K;low++)if(low%3&&irreducible(low)){modulusLow=low;break;}assert(modulusLow);cerr<<"modulus "<<K+modulusLow<<" low "<<modulusLow<<"\n";
 for(int a=0;a<K;a++){int lead=a/p[10];int t=(a%p[10])*3;xmul[a]=lead?add(t,lead==1?neg[modulusLow]:modulusLow):t;}
 // generator of multiplicative projective group; factorization G=23*3851.
 int generator=0;for(int g=2;g<K;g++){if(mon[g]==1)continue;int a=1;for(int i=0;i<23;i++)a=mulslow(a,g);if(mon[a]==1)continue;a=1;for(int i=0;i<3851;i++)a=mulslow(a,g);if(mon[a]==1)continue;generator=g;break;}assert(generator);
 fill(logg,logg+K,-1);int a=1;for(int i=0;i<G;i++){assert(a&&logg[a]<0);expn[i]=mon[a];logg[a]=logg[neg[a]]=i;a=mulslow(a,generator);}assert(mon[a]==1);for(int i=1;i<K;i++)assert(logg[i]>=0);cerr<<"generator "<<generator<<"\n";
 int id=0;for(int d=0;d<7;d++)for(int z=p[d];z<2*p[d];z++)qi[z]=id++;assert(id==Q);
}
vector<int> representatives(){vector<char>seen(K);vector<int>rep;seen[0]=seen[1]=seen[2]=true;vector<array<int,4>> mats;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++){if((a*d-b*c)%3==0)continue;int first=a?a:b?b:c?c:d;if(first==1)mats.push_back({a,b,c,d});}assert(mats.size()==24);
 for(int x=3;x<K;x++)if(!seen[x]){rep.push_back(x);int y=x,cnt=0;for(int j=0;j<11;j++){for(auto m:mats){int a=add(m[0]==0?0:m[0]==1?y:neg[y],m[1]);int b=add(m[2]==0?0:m[2]==1?y:neg[y],m[3]);assert(a&&b);int z=logdiff(logg[a],logg[b]);int r=expn[z]; // projective log loses sign: recover exact quotient by multiplying
 if(mulslow(r,b)!=a)r=neg[r];assert(mulslow(r,b)==a);assert(!seen[r]);seen[r]=true;cnt++;}y=mulslow(mulslow(y,y),y);}assert(cnt==264);}
 assert(rep.size()==671);return rep;}
void init_orbits(){fill(orbit,orbit+G,-1);vector<array<int,4>> mats;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++){if((a*d-b*c)%3==0)continue;int first=a?a:b?b:c?c:d;if(first==1)mats.push_back({a,b,c,d});}for(int l=1;l<G;l++)if(orbit[l]<0){int x=expn[l];vector<int>ls;for(auto m:mats){int a=add(m[0]==0?0:m[0]==1?x:neg[x],m[1]);int b=add(m[2]==0?0:m[2]==1?x:neg[x],m[3]);assert(a&&b);ls.push_back(logdiff(logg[a],logg[b]));}sort(ls.begin(),ls.end());ls.erase(unique(ls.begin(),ls.end()),ls.end());assert(ls.size()==12);array<int,12>row;for(int i=0;i<12;i++){assert(orbit[ls[i]]<0);orbit[ls[i]]=members.size();row[i]=ls[i];}members.push_back(row);}assert(members.size()==O);}
using Mask=array<uint64_t,V>;using BMask=array<uint64_t,W>;
struct Prefix {array<uint16_t,27> span;array<uint16_t,3> basis;uint32_t first,count;};
vector<Prefix> prefixes;vector<uint16_t> fourth;array<uint64_t,4> prefixTests{},prefixAccept{};
vector<BMask> polyBad;
vector<int> monicCodes(int dim){vector<int> v;for(int d=0;d<dim;d++)for(int x=p[d];x<2*p[d];x++)v.push_back(x);return v;}
vector<pair<int,int>> newPlanes(int d){vector<pair<int,int>> out;auto old=monicCodes(d);for(int i=0;i<p[d];i++)for(int j:old)if((i/p[deg[j]])%3==0)out.emplace_back(i,j);return out;}
vector<pair<int,int>> allPlanes(int d){vector<pair<int,int>> out;for(int k=1;k<d;k++)for(auto [i,j]:newPlanes(k))out.emplace_back(p[k]+i,j);return out;}
const vector<pair<int,int>> dummy;
vector<pair<int,int>> planes3,planes4new,planes5new;
int product(int a,int b){int c[11]={};for(int i=0,aa=a;i<=deg[a];i++,aa/=3)for(int j=0,bb=b;j<=deg[b];j++,bb/=3)c[i+j]+=(aa%3)*(bb%3);int z=0;for(int i=0;i<11;i++)z+=(c[i]%3)*p[i];return z;}
vector<int> rows(int k,const vector<int>&pv){vector<int> cs{0};for(int j=0;j<k;j++)if(find(pv.begin(),pv.end(),j)==pv.end()){int s=cs.size();for(int i=0;i<s;i++){cs.push_back(cs[i]+p[j]);cs.push_back(cs[i]+2*p[j]);}}for(auto&c:cs)c+=p[k];return cs;}
void prepare_dfs(vector<int>&bs,vector<int>&pv,const vector<int>&span,const BMask&forbidden){int d=bs.size();uint32_t begin=fourth.size();for(int k=pv.back()+1;k<=8-(4-d);k++){if(k<=3)continue;for(int x:rows(k,pv)){++prefixTests[d];bool ok=true;int np[27],n=0;for(int s:span){int z=add(x,s);if((forbidden[z/64]>>(z%64))&1){ok=false;break;}np[n++]=z;}if(!ok)continue;++prefixAccept[d];if(d==3){fourth.push_back(x);continue;}vector<int>ns=span;BMask nf=forbidden;for(int i=0;i<n;i++){int z=np[i];ns.push_back(z);for(int j=0;j<W;j++)nf[j]|=polyBad[z][j];}for(int i=0;i<n;i++)ns.push_back(add(neg[x],span[i]));bs.push_back(x);pv.push_back(k);prepare_dfs(bs,pv,ns,nf);bs.pop_back();pv.pop_back();}}
 if(d==3&&fourth.size()>begin){Prefix r;for(int i=0;i<27;i++)r.span[i]=span[i];for(int i=0;i<3;i++)r.basis[i]=bs[i];r.first=begin;r.count=fourth.size()-begin;prefixes.push_back(r);}}
void prepare(){polyBad.resize(N);vector<vector<int>>groups(K);for(int a:monicCodes(4))for(int b:monicCodes(8))groups[product(a,b)].push_back(b);for(auto&g:groups)for(int u:g)for(int v:g)if(u!=v)polyBad[u][v/64]|=1ull<<(v%64);
 vector<int>bs,pv;for(int k=0;k<=4;k++)for(int x=p[k];x<2*p[k];x++){bs={x};pv={k};++prefixTests[0];++prefixAccept[0];prepare_dfs(bs,pv,{0,x,neg[x]},polyBad[x]);}polyBad.clear();polyBad.shrink_to_fit();planes3=allPlanes(3);planes4new=newPlanes(3);planes5new=newPlanes(4);assert(planes3.size()==13&&planes4new.size()==117&&planes5new.size()==1080);assert(prefixAccept[0]==121&&prefixAccept[1]==9477&&prefixAccept[2]==509196&&prefixAccept[3]==8345214);cerr<<"prefixes "<<prefixes.size()<<" fourth "<<fourth.size()<<" tests ";for(auto x:prefixTests)cerr<<x<<",";cerr<<"\n";}
struct Search{
 vector<int>eval,lp,qclass,al;vector<Mask> forb;
 array<uint64_t,5> tested{},compatible{},survive{};uint64_t ratioops=0;int alpha;vector<int>foundB;int foundZ=-1;
 Search(int a):eval(K),lp(N),qclass(G,-1),forb(O),alpha(a){
  int pow[11];pow[0]=1;for(int i=1;i<11;i++)pow[i]=mulslow(pow[i-1],a);
  for(int x=1;x<K;x++){int d=deg[x],c=x/p[d];eval[x]=add(eval[x-c*p[d]],c==1?pow[d]:neg[pow[d]]);if(x==mon[x]){int l=logg[eval[x]];assert(l>=0&&qclass[l]==-1);qclass[l]=x<p[4]?-2:qi[mon[x/p[4]]];}}
  for(int x=1;x<N;x++)lp[x]=logg[eval[x]];
  for(int x:monicCodes(4))al.push_back(lp[x]);assert(al.size()==40);
  vector<char> isr(G);int count=0;for(int x:al)for(int y:al){int z=logdiff(x,y);if(z&&!isr[z]){isr[z]=true;count++;}}assert(count==1092);
  for(int o=0;o<O;o++){if(isr[members[o][0]]){forb[o].fill(~0ull);continue;}for(int r:members[o]){assert(!isr[r]);for(int l:al){int q=qclass[logsum(l,r)];assert(q>=0);forb[o][q/64]|=1ull<<(q%64);}}}
 }
 inline bool constrain(Mask &na,int x,int y){int r=logdiff(x,y);++ratioops;const auto&f=forb[orbit[r]];uint64_t alive=0;for(int j=0;j<V;j++){na[j]&=~f[j];alive|=na[j];}return alive!=0;}
 bool run(){Mask all;all.fill(~0ull);all[V-1]=(1ull<<(Q%64))-1;
  for(const Prefix&r:prefixes){++tested[2];int sl[27];for(int i=1;i<27;i++)sl[i]=lp[r.span[i]];Mask allow=all;bool ok=true;for(auto [i,j]:planes3)if(!constrain(allow,sl[i],sl[j])){ok=false;break;}if(!ok)continue;++survive[2];
   for(uint32_t t=r.first;t<r.first+r.count;t++){int x=fourth[t];++tested[3];Mask na=allow;bool good=true;int last=-1,logx=0;for(auto [i,j]:planes4new){if(i!=last){last=i;logx=lp[add(x,r.span[i])];}if(!constrain(na,logx,sl[j])){good=false;break;}}if(!good)continue;++survive[3];
    vector<int>bs={r.basis[0],r.basis[1],r.basis[2],x},pv;for(int b:bs)pv.push_back(deg[b]);int sp[81],pl[81];for(int i=0;i<27;i++){sp[i]=r.span[i];sp[27+i]=add(x,sp[i]);sp[54+i]=add(neg[x],sp[i]);}for(int i=1;i<81;i++)pl[i]=lp[sp[i]];
    for(int z:rows(8,pv)){++tested[4];Mask nz=na;bool pass=true;int last=-1,logz=0;for(auto [i,j]:planes5new){if(i!=last){last=i;logz=lp[add(z,sp[i])];}if(!constrain(nz,logz,pl[j])){pass=false;break;}}if(!pass)continue;++survive[4];foundB=bs;foundB.push_back(z);for(int j=0;j<Q;j++)if((nz[j/64]>>(j%64))&1){foundZ=j;break;}assert(foundZ>=0);return true;}
   }
  }
  return false;
 }
};
int main(int argc,char**argv){init();init_orbits();auto reps=representatives();prepare();int a=argc>1?stoi(argv[1]):0,b=argc>2?stoi(argv[2]):reps.size();assert(a>=0&&b<=int(reps.size())&&a<b);
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=a;i<b;i++){auto start=chrono::steady_clock::now();Search s(reps[i]);bool hit=s.run();ostringstream os;os<<i<<" alpha="<<reps[i]<<" tested=";for(auto x:s.tested)os<<x<<",";os<<" compatible=";for(auto x:s.compatible)os<<x<<",";os<<" survive=";for(auto x:s.survive)os<<x<<",";os<<" ops="<<s.ratioops<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";if(hit){os<<"FOUND alpha "<<reps[i]<<" B ";for(int x:s.foundB)os<<x<<" ";os<<" zqid "<<s.foundZ<<"\n";}
 #pragma omp critical
 {cout<<os.str();cout.flush();}
 }
}
