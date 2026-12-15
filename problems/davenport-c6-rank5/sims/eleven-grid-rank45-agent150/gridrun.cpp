// Literal G1 compressed-atom and simultaneous split search, F3^d.
#include <bits/stdc++.h>
using namespace std;const int MX=243;using B=bitset<MX>;int d,N,n;uint8_t A[MX][MX],ng[MX];int pw[5]={1,3,9,27,81};B ALL;bool bad[MX];vector<array<uint8_t,MX>> perms;vector<vector<int>> reps;set<vector<int>> seen;
int add(int a,int b){int x=0;for(int i=0;i<d;i++){int p=pw[i];x+=p*((a/p+b/p)%3);}return x;}int sub(int a,int b){return A[a][ng[b]];}
void prep(int dim){d=dim;N=1;for(int i=0;i<d;i++)N*=3;n=2*d-2;for(int a=0;a<N;a++){ALL[a]=1;bad[a]=true;for(int i=0;i<d;i++)if(a/pw[i]%3==1)bad[a]=false;ng[a]=add(a,a);for(int b=0;b<N;b++)A[a][b]=add(a,b);}vector<int> p(d);iota(p.begin(),p.end(),0);do{array<uint8_t,MX> t{};for(int a=0;a<N;a++){int z=0;for(int j=0;j<d;j++)z+=a/pw[j]%3*pw[p[j]];t[a]=z;}perms.push_back(t);}while(next_permutation(p.begin(),p.end()));}
void mark(vector<int> ext){vector<int>g(pw,pw+d);g.insert(g.end(),ext.begin(),ext.end());for(int m=0;m<(1<<n);m++)if(__builtin_popcount(m)==d){vector<int> basis,out;for(int i=0;i<n;i++)(m>>i&1?basis:out).push_back(g[i]);int inv[MX],v[MX]={0};fill(inv,inv+N,-1);inv[0]=0;int sz=1;bool indep=true;for(int b:basis){for(int i=0;i<sz;i++){int w=A[v[i]][b],u=A[w][b];if(inv[w]>=0||inv[u]>=0){indep=false;break;}inv[w]=i+sz;inv[u]=i+2*sz;v[i+sz]=w;v[i+2*sz]=u;}if(!indep)break;sz*=3;}if(!indep)continue;for(int &x:out)x=inv[x];for(auto&p:perms){vector<int>x;for(int a:out)x.push_back(p[a]);sort(x.begin(),x.end());seen.insert(x);}}assert(seen.count(ext));reps.push_back(g);}
long long normalized=0;
void census(vector<int>&ext,vector<int> sums,int lo){if((int)ext.size()==d-2){normalized++;if(!seen.count(ext))mark(ext);return;}for(int x=lo;x<N;x++){bool good=true;for(int s:sums)if(bad[A[s][x]]){good=false;break;}if(!good)continue;vector<int> t=sums;for(int s:sums)t.push_back(A[s][x]);ext.push_back(x);census(ext,t,x);ext.pop_back();}}
B shift(B b,int x){B t;for(size_t v=b._Find_first();v<(size_t)N;v=b._Find_next(v))t[A[v][x]]=1;return t;}
B subset(const vector<int>&p,int omit=-1,int omit2=-1){B b;b[0]=1;for(int i=0;i<(int)p.size();i++)if(i!=omit&&i!=omit2)b|=shift(b,p[i]);return b;}
B holes(B b){B t=ALL;for(size_t v=b._Find_first();v<(size_t)N;v=b._Find_next(v))t[ng[v]]=0;return t;}
const int G[11]={4,5,6,8,9,10,12,16,17,18,19};
struct Pair {int g,x,y;};
struct Scan{vector<int> P;int T=0,R=0;B E,K[MX],F[8][MX],F2[8][8][MX];vector<int> uniq;vector<array<uint8_t,MX>> stab;vector<int> rStab;uint8_t bil[MX][MX];B Lin[MX][3];int qr=0,pi[MX],rep[MX],projN=0;uint8_t pAdd[MX][MX],pNeg[MX],pBil[MX][MX];B fiber[MX]; struct Pat{array<int,3>a;array<int,3>r;};map<array<int,5>,vector<Pat>> patterns;long long virt=0,uc=0,atoms=0,single=0,arc=0,joint=0;int y[11];vector<Pair>C[8];B S[32];B H2[8][8][32];bool stop=false;int id;
 Scan(vector<int> p,int i):P(p),id(i){for(int a:P)T=A[T][a];E=holes(subset(P));assert(E[0]==0);for(int i=0;i<n;i++){B b=subset(P,i);for(int t=0;t<N;t++)F[i][t]=holes(shift(b,t));for(int j=i+1;j<n;j++){B b=subset(P,i,j);for(int t=0;t<N;t++)F2[i][j][t]=holes(shift(b,t));}if(find(P.begin(),P.begin()+i,P[i])==P.begin()+i)uniq.push_back(i);}sort(uniq.begin(),uniq.end(),[&](int i,int j){return F[i][0].count()<F[j][0].count();});
  int q[MX]={};for(int m=0;m<(1<<n);m++){int x=0;for(int j=0;j<n;j++)if(m>>j&1)x=A[x][P[j]];q[x]=(q[x]+(__builtin_popcount(m)%2?2:1))%3;}for(int x=0;x<N;x++)for(int y=0;y<N;y++)bil[x][y]=(q[0]+6-q[ng[x]]-q[ng[y]]+q[ng[A[x][y]]])%3;for(int x=0;x<N;x++)for(int y=0;y<N;y++)Lin[x][bil[x][y]][y]=1;
  vector<int> pSort=P;sort(pSort.begin(),pSort.end());vector<int> b;function<void(int)> search=[&](int mask){if((int)b.size()==d){array<uint8_t,MX> L{};B used;used[0]=1;int sz=1;for(int j=0;j<d;j++){for(int k=0;k<sz;k++){int u=A[L[k]][b[j]],v=A[u][b[j]];if(used[u]||used[v])return;used[u]=used[v]=1;L[k+sz]=u;L[k+2*sz]=v;}sz*=3;}vector<int> im;for(int p:P)im.push_back(L[p]);sort(im.begin(),im.end());if(im==pSort)stab.push_back(L);return;}for(int j=0;j<n;j++)if(!(mask>>j&1)){b.push_back(P[j]);search(mask|(1<<j));b.pop_back();}};search(0);sort(stab.begin(),stab.end());stab.erase(unique(stab.begin(),stab.end()),stab.end());assert(!stab.empty());
  makePatterns(q);
 }
 void makePatterns(const int q[MX]){
  vector<int> basis;for(int j=0;j<d;j++){set<int> im;for(int x=0;x<N;x++){int c=0,p=1;for(int v:basis){c+=p*bil[x][v];p*=3;}c+=p*bil[x][pw[j]];im.insert(c);}if(im.size()>size_t(pow(3,basis.size())))basis.push_back(pw[j]);}qr=basis.size();if(qr!=2)return;projN=9;
  for(int x=0;x<N;x++){pi[x]=bil[x][basis[0]]+3*bil[x][basis[1]];rep[pi[x]]=x;fiber[pi[x]][x]=1;}for(int x=0;x<9;x++){pNeg[x]=pi[ng[rep[x]]];for(int y=0;y<9;y++){pAdd[x][y]=pi[A[rep[x]][rep[y]]];pBil[x][y]=bil[rep[x]][rep[y]];}}
  int xors[2048]={},sy[2048];for(int m=1;m<2048;m++){int bit=__builtin_ctz(m);xors[m]=xors[m&(m-1)]^G[bit];}B ph[8];for(int i=0;i<n;i++)for(size_t x=F[i][0]._Find_first();x<(size_t)N;x=F[i][0]._Find_next(x))ph[i][pi[x]]=1;
  long long all=0,tot=0,accepted=0;for(int z=1;z<9;z++){vector<int>D;for(int w=0;w<9;w++)if(pBil[z][w]==2)D.push_back(w);for(int w0:D)for(int w1:D)for(int w2:D)for(int w3:D){int w[4]={w0,w1,w2,w3};vector<pair<int,int>> C[3];for(int j=0;j<3;j++){int h=3-j,need=2;for(int k=0;k<4;k++)if(k<(k^h))need=(need+3-pBil[w[k]][w[k^h]])%3;for(int a=0;a<9;a++)for(int b=0;b<9;b++)if(pBil[a][b]==need){bool ok=true;for(int k=0;k<4;k++)if((pBil[a][w[k]]+pBil[b][w[k^h]])%3!=2){ok=false;break;}if(ok)C[j].push_back({a,b});}}
  for(auto [a0,b0]:C[0])for(auto [a1,b1]:C[1])if(pBil[a0][b1]==2&&pBil[a1][b0]==2)for(auto [a2,b2]:C[2]){if(pBil[a0][b2]!=2||pBil[a1][b2]!=2||pBil[a2][b0]!=2||pBil[a2][b1]!=2)continue;if((pBil[a0][a1]+pBil[a2][z])%3!=2||(pBil[a0][a2]+pBil[a1][z])%3!=2||(pBil[a1][a2]+pBil[a0][z])%3!=2||(pBil[b0][b1]+pBil[b2][z])%3!=2||(pBil[b0][b2]+pBil[b1][z])%3!=2||(pBil[b1][b2]+pBil[b0][z])%3!=2)continue;
  all++;int y[11]={a0,a1,a2,b0,b1,b2,z,w0,w1,w2,w3};sy[0]=0;for(int m=1;m<2048;m++)sy[m]=pAdd[sy[m&(m-1)]][y[__builtin_ctz(m)]];if(sy[2047]!=pi[ng[T]])continue;bool good=true;for(int m=1;m<2047;m++)if(!xors[m]&&q[ng[rep[sy[m]]]]!=0){good=false;break;}if(!good)continue;tot++;
  B S[32];for(int m=0;m<2048;m++)S[xors[m]][sy[m]]=1;for(int i:uniq){bool ok=false;for(int g=4;g<32&&!ok;g++)for(int x=0;x<9&&!ok;x++){int xx=pAdd[pi[P[i]]][pNeg[x]];bool safe=true;for(size_t t=S[g]._Find_first();t<9;t=S[g]._Find_next(t))if(!ph[i][pAdd[x][t]]||!ph[i][pAdd[xx][t]]){safe=false;break;}if(safe)ok=true;}if(!ok){good=false;break;}}if(!good)continue;accepted++;
  int R=pAdd[pAdd[w0][w1]][pAdd[w2][w3]];array<int,5>key{R,z,pAdd[a0][b0],pAdd[a1][b1],pAdd[a2][b2]};patterns[key].push_back({{a0,a1,a2},{pAdd[w0][w1],pAdd[w0][w2],pAdd[w0][w3]}});
  }}}
  cerr<<"rank2 projection patterns "<<all<<" "<<tot<<" "<<accepted<<" keys "<<patterns.size()<<"\n";
 }
 void sums(){for(auto &b:S)b.reset();S[0][0]=1;for(int i=0;i<11;i++){B t[32];for(int g=0;g<32;g++)t[g^G[i]]=shift(S[g],y[i]);for(int g=0;g<32;g++)S[g]|=t[g];}}
 bool compat(int i,Pair p,int j,Pair q){B &b=H2[min(i,j)][max(i,j)][p.g^q.g];return b[A[p.x][q.x]]&&b[A[p.x][q.y]]&&b[A[p.y][q.x]]&&b[A[p.y][q.y]];}
 bool dfs(vector<int>&chosen,int k){if(k==n){int total=0;for(int a:P)total=A[total][a]; // Test all selections of endpoints from arbitrary split subsets.
  B b[32];for(int g=0;g<32;g++)b[g]=S[g]; // exact DP with counts capped at 3, not just reachability
  int cnt[32][MX]={},next[32][MX];cnt[0][0]=1;for(int i=0;i<11+2*n;i++){int g,t;if(i<11){g=G[i];t=y[i];}else{int j=(i-11)/2;auto p=C[j][chosen[j]];g=p.g;t=(i-11)%2?p.y:p.x;}memcpy(next,cnt,sizeof cnt);for(int g0=0;g0<32;g0++)for(int x=0;x<N;x++)if(cnt[g0][x]){int &v=next[g0^g][A[x][t]];v=min(3,v+cnt[g0][x]);}memcpy(cnt,next,sizeof cnt);}if(cnt[0][0]==2){joint++;return true;}return false;}
  for(int j=0;j<(int)C[k].size();j++){bool ok=true;for(int i=0;i<k;i++)if(!compat(i,C[i][chosen[i]],k,C[k][j])){ok=false;break;}if(ok){chosen[k]=j;if(dfs(chosen,k+1))return true;}}return false;}
 void split(){atoms++;sums(); // compressed minimality follows from exact grid; independent check of 64 zero masks by literal enumeration in debug
  for(int i:uniq){C[i].clear();for(int g=4;g<32;g++){B b=ALL;for(size_t t=S[g]._Find_first();t<(size_t)N;t=S[g]._Find_next(t)){b&=F[i][t];if(b.none())break;}for(size_t x=b._Find_first();x<(size_t)N;x=b._Find_next(x)){int z=sub(P[i],x);if(x<=(size_t)z&&b[z])C[i].push_back({g,(int)x,z});}}if(C[i].empty())return;}
  single++;for(int i=0;i<n;i++)if(find(uniq.begin(),uniq.end(),i)==uniq.end()){int j=find(P.begin(),P.begin()+i,P[i])-P.begin();C[i]=C[j];}for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int g=0;g<32;g++){B b=ALL;for(size_t t=S[g]._Find_first();t<(size_t)N;t=S[g]._Find_next(t))b&=F2[i][j][t];H2[i][j][g]=b;}
  bool changed=true;while(changed){changed=false;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){auto &v=C[i];size_t old=v.size();v.erase(remove_if(v.begin(),v.end(),[&](Pair p){for(auto q:C[j])if(compat(i,p,j,q))return false;return true;}),v.end());if(v.empty())return;changed|=v.size()!=old;}}
  arc++;vector<int>ch(n);if(dfs(ch,0)){cerr<<"PROJECTED ATOM d "<<d<<" id "<<id<<" y ";for(int t:y)cerr<<t<<' ';cerr<<" splits ";for(int i=0;i<n;i++){auto p=C[i][ch[i]];cerr<<p.g<<','<<p.x<<','<<p.y<<' ';}cerr<<'\n';}
 }
 // One pair split restricts the three exterior sums to a union of Cartesian boxes.
 // Complementing a singleton subset replaces a split endpoint by its other endpoint;
 // it is enough to use D empty or one representative pair for interior types,
 // and singleton D subsets for exterior types.
 struct Box{B d[3];int sum=-1;};
 bool feasible(const Box& b){if(b.sum<0)return true;int p[3]={0,1,2};sort(p,p+3,[&](int i,int j){return b.d[i].count()<b.d[j].count();});for(size_t x=b.d[p[0]]._Find_first();x<(size_t)N;x=b.d[p[0]]._Find_next(x))for(size_t y=b.d[p[1]]._Find_first();y<(size_t)N;y=b.d[p[1]]._Find_next(y))if(b.d[p[2]][sub(b.sum,A[x][y])])return true;return false;}
 long long boxsurv=0,boxcore=0;
 B SCore[16],ort[MX];int coreXor[128],coreSum[128];
 vector<Box> boxes(int i,const B dom[3],bool firstOnly){
  B H[16];for(int g=0;g<16;g++){H[g]=ALL;for(size_t t=SCore[g]._Find_first();t<(size_t)N;t=SCore[g]._Find_next(t)){H[g]&=F[i][t];if(H[g].none())break;}}
  vector<Box> out;
  for(int s=4;s<16;s++)for(size_t x=H[s]._Find_first();x<(size_t)N;x=H[s]._Find_next(x)){
   int z=sub(P[i],x);if(x>(size_t)z||!H[s][z])continue;Box b;bool ok=true;for(int j=0;j<3;j++){b.d[j]=dom[j];for(size_t r=b.d[j]._Find_first();r<(size_t)N;r=b.d[j]._Find_next(r))if(!H[s^(j+1)][A[r][x]]||!H[s^(j+1)][A[r][z]])b.d[j][r]=0;if(b.d[j].none()){ok=false;break;}}
   if(ok&&feasible(b)){out.push_back(b);if(firstOnly)return out;}
  }
  for(int s=0;s<16;s++)for(size_t t=H[s]._Find_first();t<(size_t)N;t=H[s]._Find_next(t))for(size_t u=t;u<(size_t)N;u=H[s]._Find_next(u)){
   int w0=ng[sub(A[t][u],P[i])],v=A[t][w0],z=A[u][w0];Box b;b.sum=A[R][ng[w0]];bool ok=true;for(int j=0;j<3;j++){b.d[j]=dom[j];for(size_t r=b.d[j]._Find_first();r<(size_t)N;r=b.d[j]._Find_next(r))if(!H[s^(j+1)][A[r][v]]||!H[s^(j+1)][A[r][z]])b.d[j][r]=0;
    // Normalization by translating the D quartet: w0 is a minimum.
    for(size_t r=b.d[j]._Find_first();r<(size_t)N;r=b.d[j]._Find_next(r))if(w0>sub(r,w0))b.d[j][r]=0;
    if(b.d[j].none()){ok=false;break;}}
   if(ok&&feasible(b)){out.push_back(b);if(firstOnly)return out;}
  }
  return out;
 }
 void full(const int v[3],int z,const int u[3],const B dom[3]){uc++;int a[3]={ng[sub(A[u[0]][u[1]],u[2])],ng[sub(A[u[0]][u[2]],u[1])],ng[sub(A[u[1]][u[2]],u[0])]};for(int i=0;i<3;i++){y[i]=a[i];y[i+3]=sub(v[i],a[i]);}y[6]=z;
  for(auto &b:SCore)b.reset();SCore[0][0]=1;coreXor[0]=coreSum[0]=0;for(int m=1;m<128;m++){int bit=__builtin_ctz(m),m0=m&(m-1);coreXor[m]=coreXor[m0]^G[bit];coreSum[m]=A[coreSum[m0]][y[bit]];SCore[coreXor[m]][coreSum[m]]=1;}
  // Test all indexed pair values, beginning with the tightest punctured hole set.
  for(int i:uniq)if(boxes(i,dom,true).empty())return;
  boxcore++;
  vector<vector<Box>> lists;for(int i:uniq)lists.push_back(boxes(i,dom,false));
  auto weight=[](const vector<Box>&v){long long n=0;for(auto &b:v)n+=(long long)b.d[0].count()*b.d[1].count()*b.d[2].count();return n;};
  sort(lists.begin(),lists.end(),[&](const auto&a,const auto&b){return weight(a)<weight(b);});
  unordered_set<int> seen;for(auto &bb:lists[0])for(size_t x=bb.d[0]._Find_first();x<(size_t)N;x=bb.d[0]._Find_next(x))for(size_t b=bb.d[1]._Find_first();b<(size_t)N;b=bb.d[1]._Find_next(b))for(size_t c=bb.d[2]._Find_first();c<(size_t)N;c=bb.d[2]._Find_next(c)){
   if(bb.sum>=0&&A[A[x][b]][c]!=bb.sum)continue;int key=(x*N+b)*N+c;if(!seen.insert(key).second)continue;int w0=ng[sub(A[A[x][b]][c],R)];int w1=sub(x,w0),w2=sub(b,w0),w3=sub(c,w0);if(w0>min({w1,w2,w3}))continue;
   bool ok=true;for(size_t j=1;j<lists.size();j++){bool found=false;for(auto &l:lists[j])if(l.d[0][x]&&l.d[1][b]&&l.d[2][c]&&(l.sum<0||A[A[x][b]][c]==l.sum)){found=true;break;}if(!found){ok=false;break;}}if(!ok)continue;
   boxsurv++;y[7]=w0;y[8]=w1;y[9]=w2;y[10]=w3;split();}
 }
 void virtuals(int b0,int b1,int b2){virt++;
  array<int,3> c0{b0,b1,b2};for(int j:rStab){array<int,3> a{stab[j][b0],stab[j][b1],stab[j][b2]};sort(a.begin(),a.end());if(a<c0)return;}
  int U=ng[A[T][R]],z=sub(U,A[A[b0][b1]][b2]);int v[3]={sub(b0,z),sub(b1,z),sub(b2,z)};int V[3]={A[v[0]][v[1]],A[v[0]][v[2]],A[v[1]][v[2]]};
  if(qr==2&&patterns.find(array<int,5>{pi[R],pi[z],pi[v[0]],pi[v[1]],pi[v[2]]})==patterns.end())return;
  if(bil[z][R]!=2)return;for(int i=0;i<3;i++)if(bil[v[i]][R]!=2)return;
  if((bil[v[0]][v[1]]+bil[v[2]][z])%3!=2||(bil[v[0]][v[2]]+bil[v[1]][z])%3!=2||(bil[v[1]][v[2]]+bil[v[0]][z])%3!=2)return;
  B W[3];for(int k=0;k<3;k++)W[k]=ort[z]&ort[v[2-k]];
  if(qr==2){array<int,5>key{pi[R],pi[z],pi[v[0]],pi[v[1]],pi[v[2]]};auto it=patterns.find(key);if(it==patterns.end())return;
   map<array<int,3>,array<B,3>> groups;for(auto &p:it->second)for(int j=0;j<3;j++)groups[p.a][j]|=fiber[p.r[j]];
   for(auto &[p,rdom]:groups)for(size_t a=fiber[p[0]]._Find_first();a<(size_t)N;a=fiber[p[0]]._Find_next(a))for(size_t b=fiber[p[1]]._Find_first();b<(size_t)N;b=fiber[p[1]]._Find_next(b)){int u0=A[a][b];if(u0>sub(V[0],u0)||(K[u0]&K[sub(V[0],u0)]&W[0]&rdom[0]).none())continue;for(size_t c=fiber[p[2]]._Find_first();c<(size_t)N;c=fiber[p[2]]._Find_next(c)){int u1=A[a][c],u2=A[b][c];if(u0==sub(V[0],u0)&&u1>sub(V[1],u1))continue;if(u0==sub(V[0],u0)&&u1==sub(V[1],u1)&&u2>sub(V[2],u2))continue;B dom[3];int u[3]={u0,u1,u2};bool ok=true;for(int k=0;k<3;k++){int i=(k+1)%3,j=(k+2)%3;dom[k]=K[u[k]]&K[sub(V[k],u[k])]&K[A[sub(u[i],u[j])][V[j]]]&K[sub(V[i],sub(u[i],u[j]))]&W[k]&rdom[k];if(dom[k].none()){ok=false;break;}}if(ok)full(v,z,u,dom);}}return;
  }
  // Cross and same-triple equations solve for a1 and a2 in exact linear fibers.
  for(int a=0;a<N;a++){int aa=sub(v[0],a),da=sub(a,aa);B bs=Lin[a][(bil[a][v[1]]+1)%3]&Lin[aa][2]&Lin[z][(4-bil[a][v[2]])%3]&Lin[v[2]][(4-bil[a][z])%3];for(size_t b=bs._Find_first();b<(size_t)N;b=bs._Find_next(b)){int bb=sub(v[1],b),db=sub(b,bb);int u0=A[a][b];if(u0>sub(V[0],u0))continue;B d0=K[u0]&K[sub(V[0],u0)]&W[0]&ort[da]&ort[db];if(d0.none())continue;
  B cs=Lin[z][(5-bil[a][b])%3]&Lin[a][(bil[a][v[2]]+1)%3]&Lin[aa][2]&Lin[b][(bil[b][v[2]]+1)%3]&Lin[bb][2];for(size_t c=cs._Find_first();c<(size_t)N;c=cs._Find_next(c)){int cc=sub(v[2],c),dc=sub(c,cc);int u1=A[a][c],u2=A[b][c];if(u0==sub(V[0],u0)&&u1>sub(V[1],u1))continue;if(u0==sub(V[0],u0)&&u1==sub(V[1],u1)&&u2>sub(V[2],u2))continue;
  int t=sub(u1,u2);B dom[3];dom[0]=d0&K[A[t][V[2]]]&K[sub(V[1],t)];if(dom[0].none())continue;t=sub(u2,u0);dom[1]=K[u1]&K[sub(V[1],u1)]&K[A[t][V[0]]]&K[sub(V[2],t)]&W[1]&ort[da]&ort[dc];if(dom[1].none())continue;t=sub(u0,u1);dom[2]=K[u2]&K[sub(V[2],u2)]&K[A[t][V[1]]]&K[sub(V[0],t)]&W[2]&ort[db]&ort[dc];if(dom[2].none())continue;int u[3]={u0,u1,u2};full(v,z,u,dom);}}}

 }
 void run(){B ss=subset(P);for(size_t rr=E._Find_first();rr<(size_t)N;rr=E._Find_next(rr)){R=rr;bool canon=true;for(auto &p:stab)if(p[R]<R){canon=false;break;}if(!canon)continue;rStab.clear();for(int j=0;j<(int)stab.size();j++)if(stab[j][R]==R)rStab.push_back(j);for(int a=0;a<N;a++){ort[a].reset();for(int t=0;t<N;t++)if(bil[a][sub(ng[t],R)]==0)ort[a][t]=1;}B H=holes(ss|shift(ss,R));for(int x=0;x<N;x++){K[x].reset();for(int r=0;r<N;r++)if(E[A[x][r]]&&E[A[x][sub(R,r)]])K[x][r]=1;}for(size_t a=H._Find_first();a<(size_t)N;a=H._Find_next(a))for(size_t b=a;b<(size_t)N;b=H._Find_next(b))for(size_t c=b;c<(size_t)N;c=H._Find_next(c))virtuals(a,b,c);cerr<<"id "<<id<<" R "<<R<<" H "<<H.count()<<" core "<<uc<<" boxcore "<<boxcore<<" single "<<single<<" stab "<<stab.size()<<"\n";}}
};
int satRank(const vector<int>&p){int sat=0;for(int m=1;m<(1<<n);m++){int k=__builtin_popcount(m);if(k%2||k<=2*sat)continue;B span;span[0]=1;for(int j=0;j<n;j++)if(m>>j&1){B b=span;span|=shift(b,p[j]);span|=shift(b,ng[p[j]]);}if(span.count()==(unsigned)pow(3,k/2))sat=k/2;}return sat;}
int bilRank(const vector<int>&p){int q[MX]={};for(int m=0;m<(1<<n);m++){int x=0;for(int j=0;j<n;j++)if(m>>j&1)x=A[x][p[j]];q[x]=(q[x]+(__builtin_popcount(m)%2?2:1))%3;}B span;span[0]=1;for(int i=0;i<d;i++){int x=0;for(int j=0;j<d;j++)x+=pw[j]*((q[0]+6-q[ng[pw[i]]]-q[ng[pw[j]]]+q[ng[A[pw[i]][pw[j]]]])%3);B b=span;span|=shift(b,x);span|=shift(b,ng[x]);}int r=0,sz=span.count();while(sz>1){sz/=3;r++;}return r;}
int main(int argc,char**argv){assert(argc>=3);prep(atoi(argv[1]));vector<int>ext;census(ext,{0},1);assert(normalized==(long long)seen.size());if(d==4)assert(normalized==1705&&reps.size()==26);if(d==5)assert(normalized==889280&&reps.size()==516);cerr<<"dimension "<<d<<" normalized "<<normalized<<" orbits "<<reps.size()<<'\n';
 struct Entry{int id,sat,rank,holes;};vector<Entry>entries;int unsat=0;for(int i=0;i<(int)reps.size();i++){auto &p=reps[i];Entry e{i+1,satRank(p),bilRank(p),(int)holes(subset(p)).count()};entries.push_back(e);unsat+=e.sat==0;}if(d==4)assert(unsat==16);if(d==5)assert(unsat==351);
 string mode=argv[2];if(mode=="--list"){for(auto e:entries){cout<<e.id<<' '<<e.sat<<' '<<e.rank<<' '<<e.holes;for(int a:reps[e.id-1])cout<<' '<<a;cout<<'\n';}return 0;}
 vector<int>ids;if(mode=="--ids"){for(int i=3;i<argc;i++){int id=atoi(argv[i]);assert(id>=1&&id<=(int)reps.size());ids.push_back(id);}}
 else if(mode=="--shard"){assert(argc>=5);int j=atoi(argv[3]),k=atoi(argv[4]),r=argc>5?atoi(argv[5]):0;assert(0<=j&&j<k);sort(entries.begin(),entries.end(),[](auto a,auto b){return make_tuple(-a.rank,a.holes,a.id)<make_tuple(-b.rank,b.holes,b.id);});int c=0;for(auto e:entries)if(!e.sat&&(!r||e.rank==r)){if(c++%k==j)ids.push_back(e.id);}cerr<<"shard "<<j<<" of "<<k<<" rank "<<r<<" classes "<<ids.size()<<"\n";}
 else {int lo=atoi(argv[2]),hi=argc>3?atoi(argv[3]):(int)reps.size();for(int i=lo;i<=hi;i++)ids.push_back(i);}
 long long totals[8]={};for(int i:ids){Scan s(reps[i-1],i);s.run();cout<<i<<" P ";for(int a:s.P)cout<<a<<' ';cout<<" virtual "<<s.virt<<" core "<<s.uc<<" boxcore "<<s.boxcore<<" boxsurv "<<s.boxsurv<<" atoms "<<s.atoms<<" single "<<s.single<<" arc "<<s.arc<<" joint "<<s.joint<<endl;long long v[]={s.virt,s.uc,s.boxcore,s.boxsurv,s.atoms,s.single,s.arc,s.joint};for(int j=0;j<8;j++)totals[j]+=v[j];if(s.joint){cerr<<"JOINT SURVIVOR: inspect witness, not an exclusion!\n";return 2;}}cout<<"TOTAL classes "<<ids.size()<<' ';for(auto a:totals)cout<<a<<' ';cout<<" PASS\n";}
