#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <unordered_set>
#include <string>
#include <climits>
#include <bitset>
using namespace std;
using Arr=array<int,16>;
int M[16][16],iv[16],Tr[16];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int rank4(array<int,4> a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!(a[k]>>j&1))k++;if(k==4)continue;swap(a[r],a[k]);for(int i=0;i<4;i++)if(i!=r&&(a[i]>>j&1))a[i]^=a[r];r++;}return r;}
int plane(int a,int b){assert(a&&b&&a!=b);return (1<<a)|(1<<b)|(1<<(a^b));}
int orbit[65536],orbsize[3],rep[3],idx[65536];vector<int> planes;
uint64_t kernelPlanes[4096];bool bad[4096];
vector<pair<int,int>> good[16];int av[16],bv[16];
uint64_t nodes[5];vector<array<int,256>> Ls;vector<array<int,8>> Ecols;
array<int,4> matrixRows(int f){return {0,f&15,f>>4&15,f>>8&15};}
int ev(array<int,4> f,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=f[i];return z;}
void check(){int masks[4];array<int,8> cols;for(int i=0;i<4;i++){int z=1<<i,a=av[z],b=bv[z],c=M[iv[8]][z^M[2][a]^M[4][b]];cols[i]=a;cols[i+4]=b;int m=0;for(int j=0;j<12;j++){int t=1<<(j%4);int v=j<4?a:j<8?b:c;if(Tr[M[t][v]])m|=1<<j;}masks[i]=m;}
 vector<int> L={0};int pivot[4],r=0;for(int j=0;j<12;j++){int k=r;while(k<4&&!(masks[k]>>j&1))k++;if(k==4)continue;swap(masks[r],masks[k]);for(int i=0;i<4;i++)if(i!=r&&(masks[i]>>j&1))masks[i]^=masks[r];pivot[r]=j;r++;if(r==4)break;}assert(r==4);
 for(int j=0;j<12;j++){bool p=false;for(int i=0;i<4;i++)p|=pivot[i]==j;if(p)continue;int x=1<<j;for(int i=0;i<4;i++)if(masks[i]>>j&1)x|=1<<pivot[i];int n=L.size();for(int i=0;i<n;i++)L.push_back(L[i]^x);}
 assert(L.size()==256);array<int,256> l;copy(L.begin(),L.end(),l.begin());for(int f:l)if(f)assert(!bad[f]);Ls.push_back(l);Ecols.push_back(cols);
}
void dfs(int d){nodes[d]++;if(d==4){check();return;}int s=1<<d;for(auto [a,b]:good[s]){bool ok=true;for(int i=1;i<s;i++){int z=s^i,aa=a^av[i],bb=b^bv[i],cc=M[iv[8]][z^M[2][aa]^M[4][bb]];if(rank4({z,aa,bb,cc})!=4){ok=false;break;}}if(!ok)continue;for(int i=0;i<s;i++){av[s+i]=a^av[i];bv[s+i]=b^bv[i];}dfs(d+1);}}
struct Four {bitset<256> set; array<int,3> c{};};
vector<Four> four;
int cls[256];
int goal[3];

struct Tri { bitset<256> set; int p[3]; int mask; };
vector<Tri> triList;
vector<int> triBy[256];
bitset<4096> Hcur[256];
int clsCur[256];
struct Aff { bool ok=false; int off=0; vector<int> basis; int count=0; };
int insertBasis(vector<int>& b,int x){
  for(int v:b){int p=31-__builtin_clz((unsigned)v);if((x>>p)&1)x^=v;}
  if(!x)return 0;
  int p=31-__builtin_clz((unsigned)x);auto it=b.begin();while(it!=b.end()&&(31-__builtin_clz((unsigned)*it))>p)++it;b.insert(it,x);
  for(auto &v:b)if(v!=x&&((v>>p)&1))v^=x;
  return 1;
}
Aff affineOf(const bitset<4096>& s){
  Aff a;a.count=(int)s.count();if(!a.count)return a;
  for(int i=0;i<4096;i++)if(s.test(i)){a.off=i;break;}
  for(int i=0;i<4096;i++)if(s.test(i))insertBasis(a.basis,i^a.off);
  a.ok=((1u<<a.basis.size())==(unsigned)a.count);
  return a;
}
bool inSpan(vector<int> b,int x){
  for(int v:b){int p=31-__builtin_clz((unsigned)v);if((x>>p)&1)x^=v;}
  return x==0;
}
bool xorCompatible(const bitset<4096>& A,const bitset<4096>& B,const bitset<4096>& C){
  int na=(int)A.count(),nb=(int)B.count(),nc=(int)C.count();if(!na||!nb||!nc)return false;
  if(na+nb>4096)return true;
  Aff a=affineOf(A),b=affineOf(B),c=affineOf(C);
  if(a.ok&&b.ok&&c.ok){vector<int> v=a.basis;for(int x:b.basis)insertBasis(v,x);for(int x:c.basis)insertBasis(v,x);return inSpan(v,a.off^b.off^c.off);}
  for(int x=0;x<4096;x++)if(A.test(x))for(int y=0;y<4096;y++)if(B.test(y)&&C.test(x^y))return true;
  return false;
}
int tripleMask(int x,int y,int z){
  int mask=7;int ps[3]={x,y,z};
  for(int p:ps){if(clsCur[p]==0)return 0;if(clsCur[p]!=7)mask&=clsCur[p];}
  if(!mask)return 0;
  for(int j=0;j<3;j++)if(mask&(1<<j)){
    bool allPure=(clsCur[x]==(1<<j)&&clsCur[y]==(1<<j)&&clsCur[z]==(1<<j));
    if(allPure&&!xorCompatible(Hcur[x],Hcur[y],Hcur[z]))mask&=~(1<<j);
  }
  return mask;
}
void buildTriples(const bitset<256>& un){
  triList.clear();for(auto &v:triBy)v.clear();
  vector<int> pts;for(int x=1;x<256;x++)if(un.test(x))pts.push_back(x);
  for(int ai=0;ai<(int)pts.size();ai++)for(int bi=ai+1;bi<(int)pts.size();bi++){
    int x=pts[ai],y=pts[bi],z=x^y;if(!z||!un.test(z)||!(y<z))continue;
    int m=tripleMask(x,y,z);if(!m)continue;
    Tri t;t.p[0]=x;t.p[1]=y;t.p[2]=z;t.mask=m;t.set.set(x);t.set.set(y);t.set.set(z);
    int id=triList.size();triList.push_back(t);for(int p:t.p)triBy[p].push_back(id);
  }
}
unordered_set<string> deadStates;
bool exactCoverRec(bitset<256> rem,array<int,3> cnt){
  if(rem.none())return cnt==array<int,3>{15,15,5};
  int need=15-cnt[0]+15-cnt[1]+5-cnt[2];if((int)rem.count()!=3*need)return false;
  string key(35,'\0');for(int i=0;i<256;i++)if(rem.test(i))key[i/8]|=(char)(1<<(i%8));key[32]=(char)cnt[0];key[33]=(char)cnt[1];key[34]=(char)cnt[2];if(deadStates.count(key))return false;
  int best=-1,bestN=INT_MAX;
  for(int p=1;p<256;p++)if(rem.test(p)){
    int n=0;for(int id:triBy[p]){const Tri&t=triList[id];if((t.set&rem)!=t.set)continue;for(int j=0;j<3;j++)if((t.mask&(1<<j))&&cnt[j]<(j==2?5:15))n++;}
    if(n<bestN){bestN=n;best=p;if(n==0)break;}
  }
  if(best<0||bestN==0){deadStates.insert(key);return false;}
  for(int id:triBy[best]){const Tri&t=triList[id];if((t.set&rem)!=t.set)continue;bitset<256> nr=rem^t.set;
    for(int j=0;j<3;j++)if((t.mask&(1<<j))&&cnt[j]<(j==2?5:15)){auto nc=cnt;nc[j]++;if(exactCoverRec(nr,nc))return true;}
  }
  deadStates.insert(key);return false;
}
bool exactPartition(const bitset<256>& un){
  if(un.count()!=105)return false;int avail[3]={};
  for(int x=1;x<256;x++)if(un.test(x))for(int j=0;j<3;j++)if(clsCur[x]==7||clsCur[x]==(1<<j))avail[j]++;
  if(avail[0]<45||avail[1]<45||avail[2]<15)return false;
  buildTriples(un);if(triList.empty())return false;deadStates.clear();return exactCoverRec(un,{});
}
bool spreadExact(vector<int> cand,int n,array<int,3> c,bitset<256> un){
  if(n==0)return exactPartition(un);
  if((int)cand.size()<n)return false;
  bitset<256> possible=un;for(int i:cand)possible|=four[i].set;if(possible.count()<(size_t)(15*n+un.count()))return false;
  for(int k=0;k<=(int)cand.size()-n;k++){
    int i=cand[k];if((four[i].set&un).any())continue;array<int,3>d=c;bool ok=true;for(int j=0;j<3;j++){d[j]+=four[i].c[j];if(d[j]>goal[j])ok=false;}if(!ok)continue;
    bitset<256> nu=un|four[i].set;vector<int> next;for(int t=k+1;t<(int)cand.size();t++){int l=cand[t];if((four[i].set&four[l].set).none()&&(un&four[l].set).none())next.push_back(l);}
    if(spreadExact(move(next),n-1,d,nu))return true;
  }
  return false;
}
void listFour(vector<int> &span,int piv,int last){
 if(span.size()==16){Four x;for(int z:span)if(z){x.set.set(z);if(cls[z]>=0)x.c[cls[z]]++;}for(int j=0;j<3;j++)if(x.c[j]>goal[j])return;four.push_back(x);return;}
 for(int h=last+1;h<8;h++)for(int v=1<<h;v<1<<(h+1);v++)if(!(v&piv)&&cls[v]!=-2){bool ok=true;for(int z:span)if(cls[v^z]==-2){ok=false;break;}if(!ok)continue;int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^v);listFour(span,piv|(1<<h),h);span.resize(n);}
}
bool spread(vector<int> cand, int n,array<int,3> c){
 if(n==0)return true;
 if((int)cand.size()<n)return false;
 // A 15n-point disjoint set must fit in the union of remaining candidate points.
 bitset<256> un;for(int i:cand)un|=four[i].set;if(un.count()<(size_t)(15*n))return false;
 for(int k=0;k<=(int)cand.size()-n;k++){int i=cand[k];array<int,3> d=c;bool ok=true;for(int j=0;j<3;j++){d[j]+=four[i].c[j];if(d[j]>goal[j])ok=false;}if(!ok)continue;vector<int> next;for(int t=k+1;t<(int)cand.size();t++){int l=cand[t];if((four[i].set&four[l].set).none())next.push_back(l);}if(spread(move(next),n-1,d))return true;}
 return false;
}

bitset<4096> allowed[3][35];
int Fr[4][16];
Arr alignTransform(const Arr& t,int a,int i,int j){Arr v;for(int p=0;p<16;p++)v[p]=Fr[j][M[t[M[a][Fr[i][p]]]][iv[t[a]]]];return v;}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;for(int a=0;a<16;a++){int b=M[a][a],c=M[b][b],d=M[c][c];Tr[a]=a^b^c^d;assert(Tr[a]<2);Fr[0][a]=a;Fr[1][a]=b;Fr[2][a]=c;Fr[3][a]=d;}
 fill(orbit,orbit+65536,-1);int orbs=0;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++){int m=plane(a,b);if(orbit[m]>=0)continue;set<int> o;for(int c=1;c<16;c++)o.insert(plane(M[a][c],M[b][c]));assert(orbs<3);orbsize[orbs]=o.size();rep[orbs]=m;for(int p:o)orbit[p]=orbs;orbs++;}assert(orbs==3);for(int m=0;m<65536;m++)if(orbit[m]>=0){idx[m]=planes.size();planes.push_back(m);}assert(planes.size()==35);
 for(int f=0;f<4096;f++){auto a=matrixRows(f);for(int w=0;w<16;w++){int ker=0;for(int p=1;p<16;p++)if(ev(a,p)==M[p][w])ker|=1<<p;int n=__builtin_popcount((unsigned)ker);if(n>=7){bad[f]=true;break;}if(n==3){assert(orbit[ker]>=0);kernelPlanes[f]|=1ull<<idx[ker];}}}
 for(int j=0;j<3;j++)for(int pi=0;pi<35;pi++)if(orbit[planes[pi]]==j){int P=planes[pi],p=__builtin_ctz((unsigned)P),q=__builtin_ctz((unsigned)(P^(1<<p)));int E=rep[j]|1;int shift=0;for(int e=0;e<16;e++)if(E>>e&1)for(int e2=0;e2<16;e2++)if(E>>e2&1)shift|=1<<(M[q][e]^M[p][e2]);for(int h=0;h<4096;h++){auto a=matrixRows(h);int v=M[q][ev(a,p)]^M[p][ev(a,q)];if(!(shift>>v&1))allowed[j][pi].set(h);}}
 for(int z=1;z<16;z++)for(int a=0;a<16;a++)for(int b=0;b<16;b++){int c=M[iv[8]][z^M[2][a]^M[4][b]];if(rank4({z,a,b,c})==4)good[z].push_back({a,b});}dfs(0);cout<<"extensions "<<Ls.size()<<"\n";
 set<Arr> all,done;for(int a=2;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)if(rank4({1,a,b,c})==4){Arr t;for(int p=0;p<16;p++)t[p]=ev({1,a,b,c},p);all.insert(t);}assert(all.size()==1344);
 int orbc=0;uint64_t totalSplit=0,totalNon=0;for(auto &t:all)if(!done.count(t)){set<Arr> orb;for(int a=1;a<16;a++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)orb.insert(alignTransform(t,a,i,j));for(auto v:orb){assert(all.count(v));done.insert(v);}orbc++;
 int tau[35];for(int pi=0;pi<35;pi++){int P=planes[pi],p=__builtin_ctz((unsigned)P),q=__builtin_ctz((unsigned)(P^(1<<p)));tau[pi]=idx[plane(t[p],t[q])];}
 int F[4096]={},S[4096]={};for(int f=1;f<4096;f++)if(!bad[f]){uint64_t k=kernelPlanes[f],mapped=0;int m=0;while(k){int i=__builtin_ctzll(k);k&=k-1;int j=tau[i];mapped|=1ull<<j;m|=1<<orbit[planes[j]];}if(!m){F[f]=S[f]=7;}else if(!(m&(m-1))){F[f]=m;int j=__builtin_ctz(m);bitset<4096> h;h.set();while(mapped){int i=__builtin_ctzll(mapped);mapped&=mapped-1;h&=allowed[j][i];}if(h.any())S[f]=m;}}
 uint64_t cap=0,trips=0,fours=0,spreads=0;
 map<array<int,4>,uint64_t> survivors;
 for(int lidx=0;lidx<(int)Ls.size();lidx++){
  const auto& l=Ls[lidx];array<int,4> count{};for(int f:l)if(f){int m=F[f];if(m==7)count[0]++;else if(m)count[__builtin_ctz(m)+1]++;}
  int def=0;for(int j=0;j<3;j++)def+=max(0,3*orbsize[j]-count[j+1]);if(def>count[0])continue;cap++;
  int elig[3]={};bool ok=true;
  for(int j=0;j<3;j++){
   vector<int> v;for(int x=1;x<256;x++)if(S[l[x]]==7||S[l[x]]==(1<<j))v.push_back(x);
   for(int x:v){for(int y:v)if(x!=y&&(F[l[x^y]]==7||F[l[x^y]]==(1<<j))&&(orbsize[j]==5||!(kernelPlanes[l[x]]&kernelPlanes[l[y]]))){if(orbsize[j]!=5)assert(!(kernelPlanes[l[x]]&kernelPlanes[l[x^y]])&&!(kernelPlanes[l[y]]&kernelPlanes[l[x^y]]));elig[j]++;break;}}
   if(elig[j]<3*orbsize[j]){ok=false;break;}
  }if(!ok)continue;trips++;
  for(int x=1;x<256;x++){int m=S[l[x]];cls[x]=m==7?-1:(!m?-2:__builtin_ctz(m));clsCur[x]=m;Hcur[x].reset();if(m==7)Hcur[x].set();else if(m){int j=__builtin_ctz(m);Hcur[x].set();uint64_t kk=kernelPlanes[l[x]];while(kk){int pi=__builtin_ctzll(kk);kk&=kk-1;Hcur[x]&=allowed[j][tau[pi]];}}}cls[0]=-1;clsCur[0]=7;Hcur[0].set();
  for(int j=0;j<3;j++)goal[j]=3*orbsize[j];four.clear();vector<int> s={0};listFour(s,0,-1);if(four.size()<7)continue;
  bitset<256> un;for(auto &x:four)un|=x.set;if(un.count()<105)continue;
  for(int j=0;j<3;j++){int nn=0;for(int x=1;x<256;x++)if(un.test(x)&&(cls[x]==j||cls[x]==-1))nn++;if(nn<goal[j]){ok=false;break;}}
  if(!ok)continue;fours++;
  vector<int> cand;for(int i=0;i<(int)four.size();i++)cand.push_back(i);if(!spreadExact(move(cand),7,{},{}))continue;spreads++;
  survivors[count]++;
  cout<<"SURV align="<<orbc<<" l="<<lidx<<" count="<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" four="<<four.size()<<" cols=";for(int v:Ecols[lidx])cout<<v<<",";cout<<"\n";
  cout.flush();
 }
 totalNon+=cap;totalSplit+=spreads;
 cout<<"ALIGN "<<orbc<<" orbit="<<orb.size()<<" columns="<<t[1]<<","<<t[2]<<","<<t[4]<<","<<t[8]<<" cap="<<cap<<" triples="<<trips<<" fours="<<fours<<" spreads="<<spreads<<"\n";for(auto &[c,n]:survivors)cout<<"H "<<c[0]<<","<<c[1]<<","<<c[2]<<","<<c[3]<<":"<<n<<"\n";cout.flush();
 }assert(done==all);cout<<"alignments="<<orbc<<" total nonsplit="<<totalNon<<" total split="<<totalSplit<<"\n";
}
