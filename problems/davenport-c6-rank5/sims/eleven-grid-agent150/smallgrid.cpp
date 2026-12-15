// Exact low-dimensional quotient obstruction for support 000f1770.
#include <bits/stdc++.h>
using namespace std;
constexpr int M=243; using B=bitset<M>;
int d,N,n,pw[]={1,3,9,27,81}; uint8_t A[M][M],neg[M]; B ALL;
bool bad[M]; vector<array<uint8_t,M>> perms; set<vector<int>> seen; vector<vector<int>> reps;
int add(int a,int b){int x=0;for(int i=0;i<d;i++){int p=pw[i];x+=p*((a/p+b/p)%3);}return x;}
int sub(int a,int b){return A[a][neg[b]];}
void prep(int dim){d=dim;N=1;for(int i=0;i<d;i++)N*=3;n=2*d-2;
 for(int a=0;a<N;a++){ALL[a]=1;bad[a]=true;for(int i=0;i<d;i++)if(a/pw[i]%3==1)bad[a]=false;neg[a]=add(a,a);for(int b=0;b<N;b++)A[a][b]=add(a,b);}
 vector<int> p(d);iota(p.begin(),p.end(),0);do{array<uint8_t,M> t{};for(int a=0;a<N;a++)for(int j=0;j<d;j++)t[a]+=a/pw[j]%3*pw[p[j]];perms.push_back(t);}while(next_permutation(p.begin(),p.end()));}
void mark(vector<int> ext){vector<int> g(pw,pw+d);g.insert(g.end(),ext.begin(),ext.end());
 for(int m=0;m<(1<<n);m++)if(__builtin_popcount(m)==d){vector<int> basis,out;for(int i=0;i<n;i++)(m>>i&1?basis:out).push_back(g[i]);int inv[M],v[M]={0};fill(inv,inv+N,-1);inv[0]=0;int sz=1;bool indep=true;
  for(int b:basis){for(int i=0;i<sz;i++){int w=A[v[i]][b],u=A[w][b];if(inv[w]>=0||inv[u]>=0){indep=false;break;}inv[w]=i+sz;inv[u]=i+2*sz;v[i+sz]=w;v[i+2*sz]=u;}if(!indep)break;sz*=3;}if(!indep)continue;
  for(int &x:out)x=inv[x];for(auto&p:perms){vector<int>x;for(int a:out)x.push_back(p[a]);sort(x.begin(),x.end());seen.insert(x);}}
 assert(seen.count(ext));reps.push_back(g);}
long long normalized=0;
void census(vector<int>&ext,vector<int> sums,int lo){if((int)ext.size()==d-2){normalized++;if(!seen.count(ext))mark(ext);return;}
 for(int x=lo;x<N;x++){bool good=true;for(int s:sums)if(bad[A[s][x]]){good=false;break;}if(!good)continue;vector<int> t=sums;for(int s:sums)t.push_back(A[s][x]);ext.push_back(x);census(ext,t,x);ext.pop_back();}}
B shift(B b,int x){B t;for(size_t v=b._Find_first();v<(size_t)N;v=b._Find_next(v))t[A[v][x]]=1;return t;}
B subset(const vector<int>&p,int omit=-1){B b;b[0]=1;for(int i=0;i<(int)p.size();i++)if(i!=omit)b|=shift(b,p[i]);return b;}
B holes(B b){B t=ALL;for(size_t v=b._Find_first();v<(size_t)N;v=b._Find_next(v))t[neg[v]]=0;return t;}
int saturated(const vector<int>&p){int best=0;for(int m=1;m<(1<<n);m++){int k=__builtin_popcount(m);if(k%2||k<=2*best)continue;B span;span[0]=1;for(int j=0;j<n;j++)if(m>>j&1){B b=span;span|=shift(b,p[j]);span|=shift(b,neg[p[j]]);}if(span.count()==(unsigned)pw[k/2])best=k/2;}return best;}
const int G[11]={4,5,6,8,9,10,12,16,17,18,19};
struct Scan{vector<int> P;int T=0,R=0,y[11];B E,K[M],F[8][M];long long virt=0,core=0,atoms=0,single=0;
 Scan(vector<int> p):P(p){for(int a:P)T=A[T][a];E=holes(subset(P));assert(!E[0]);for(int i=0;i<n;i++){B b=subset(P,i);for(int t=0;t<N;t++)F[i][t]=holes(shift(b,t));}}
 void split(){atoms++;B S[32];S[0][0]=1;for(int i=0;i<11;i++){B t[32];for(int g=0;g<32;g++)t[g^G[i]]=shift(S[g],y[i]);for(int g=0;g<32;g++)S[g]|=t[g];}
  for(int i=0;i<n;i++){bool found=false;for(int g=4;g<32&&!found;g++){B b=ALL;for(size_t t=S[g]._Find_first();t<(size_t)N;t=S[g]._Find_next(t)){b&=F[i][t];if(b.none())break;}for(size_t x=b._Find_first();x<(size_t)N;x=b._Find_next(x))if(b[sub(P[i],x)]){found=true;break;}}if(!found)return;}single++;}
 void full(const int v[3],int z,const int u[3],const B dom[3]){core++;int a[3]={neg[sub(A[u[0]][u[1]],u[2])],neg[sub(A[u[0]][u[2]],u[1])],neg[sub(A[u[1]][u[2]],u[0])]};for(int i=0;i<3;i++){y[i]=a[i];y[i+3]=sub(v[i],a[i]);}y[6]=z;
  for(size_t x=dom[0]._Find_first();x<(size_t)N;x=dom[0]._Find_next(x))for(size_t b=dom[1]._Find_first();b<(size_t)N;b=dom[1]._Find_next(b))for(size_t c=dom[2]._Find_first();c<(size_t)N;c=dom[2]._Find_next(c)){int w0=neg[sub(A[A[x][b]][c],R)],w1=sub(x,w0),w2=sub(b,w0),w3=sub(c,w0);if(w0>min({w1,w2,w3}))continue;y[7]=w0;y[8]=w1;y[9]=w2;y[10]=w3;split();}}
 void virtuals(int b0,int b1,int b2){virt++;int U=neg[A[T][R]],z=sub(U,A[A[b0][b1]][b2]);int v[3]={sub(b0,z),sub(b1,z),sub(b2,z)},V[3]={A[v[0]][v[1]],A[v[0]][v[2]],A[v[1]][v[2]]};B D[3][M],X[3][M];vector<int> ulist[3];
  for(int k=0;k<3;k++){int i=(k+1)%3,j=(k+2)%3;for(int t=0;t<N;t++){D[k][t]=K[t]&K[sub(V[k],t)];if(D[k][t].any())ulist[k].push_back(t);X[k][t]=K[A[t][V[j]]]&K[sub(V[i],t)];}if(ulist[k].empty())return;}
  for(int a:ulist[0]){if(a>sub(V[0],a))continue;for(int b:ulist[1]){if(a==sub(V[0],a)&&b>sub(V[1],b))continue;B x=X[2][sub(a,b)];if(x.none())continue;for(int c:ulist[2]){if(a==sub(V[0],a)&&b==sub(V[1],b)&&c>sub(V[2],c))continue;B dom[3];dom[2]=D[2][c]&x;if(dom[2].none())continue;dom[0]=D[0][a]&X[0][sub(b,c)];if(dom[0].none())continue;dom[1]=D[1][b]&X[1][sub(c,a)];if(dom[1].none())continue;int u[3]={a,b,c};full(v,z,u,dom);}}}}
 void run(){B ss=subset(P);for(size_t rr=E._Find_first();rr<(size_t)N;rr=E._Find_next(rr)){R=rr;B H=holes(ss|shift(ss,R));for(int x=0;x<N;x++){K[x].reset();for(int r=0;r<N;r++)if(E[A[x][r]]&&E[A[x][sub(R,r)]])K[x][r]=1;}
  for(size_t a=H._Find_first();a<(size_t)N;a=H._Find_next(a))for(size_t b=a;b<(size_t)N;b=H._Find_next(b))for(size_t c=b;c<(size_t)N;c=H._Find_next(c))virtuals(a,b,c);}}
};
int main(int argc,char**argv){assert(argc==2);int dim=atoi(argv[1]);assert(dim==2||dim==3||dim==5);prep(dim);vector<int>ext;census(ext,{0},1);assert(normalized==(long long)seen.size());cout<<"dimension "<<d<<" normalized "<<normalized<<" orbits "<<reps.size()<<'\n';
 if(d==5){int hist[5]={};for(auto&p:reps)hist[saturated(p)]++;assert(normalized==889280&&reps.size()==516&&hist[2]==39&&hist[3]==9);cout<<"saturated rank histogram ";for(int k=0;k<=4;k++)cout<<hist[k]<<' ';cout<<'\n';return 0;}
 long long totals[4]={};for(auto&p:reps){Scan s(p);s.run();cout<<"P ";for(int a:p)cout<<a<<' ';cout<<" virtual "<<s.virt<<" core "<<s.core<<" atoms "<<s.atoms<<" single "<<s.single<<'\n';long long v[]={s.virt,s.core,s.atoms,s.single};for(int j=0;j<4;j++)totals[j]+=v[j];assert(!s.single);}
 if(d==2)assert(normalized==1&&reps.size()==1&&totals[0]==32&&totals[1]==22&&totals[2]==24);else assert(normalized==19&&reps.size()==4&&totals[0]==2992&&totals[1]==40444&&totals[2]==401661);cout<<"TOTAL ";for(auto a:totals)cout<<a<<' ';cout<<" PASS\n";}
