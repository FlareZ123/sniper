#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;using V=vector<U>;
struct FF{
 int q,p,Q,M,S,n,D,B,H;array<int,9> pw{};array<int,8> c{};
 vector<int> lg,ex;int ad[9][9]{},ml[9][9]{},neg[9]{},iv[9]{};vector<int> add2;
 FF(int q_):q(q_),p(q==9?3:q){pw[0]=1;for(int i=1;i<=8;i++)pw[i]=pw[i-1]*q;Q=pw[8];M=Q-1;S=M/(q-1);n=(pw[4]+1)/2;D=S/n;B=pw[2];H=pw[4];
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){if(q==9){int x=a%3,y=a/3,u=b%3,v=b/3;ad[a][b]=(x+u)%3+3*((y+v)%3);ml[a][b]=(x*u+6-y*v%3)%3+3*((x*v+y*u)%3);}else{ad[a][b]=(a+b)%q;ml[a][b]=a*b%q;}}
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){if(!ad[a][b])neg[a]=b;if(ml[a][b]==1)iv[a]=b;}
  add2.resize(B*B);for(int a=0;a<B;a++)for(int b=0;b<B;b++)add2[a*B+b]=ad[a%q][b%q]+q*ad[a/q][b/q];
  int t=M;V factors;for(int r=2;r*r<=t;r++)if(t%r==0){factors.push_back(r);while(t%r==0)t/=r;}if(t>1)factors.push_back(t);
  mt19937_64 rng(794319+q);int tries=0;
  do{tries++;c[0]=1+rng()%(q-1);for(int j=1;j<8;j++)c[j]=rng()%q;}while(!primitive(factors));
  cout<<"q="<<q<<" poly ";for(int a:c)cout<<a<<",";cout<<" tries="<<tries<<" M="<<M<<" S="<<S<<" n="<<n<<" D="<<D<<endl;
  lg.assign(Q,-1);ex.resize(M);int x=1;for(int j=0;j<M;j++){assert(x&&lg[x]==-1);ex[j]=x;lg[x]=j;x=timesg(x);}assert(x==1);
 }
 int add(int a,int b)const{return add2[(a%B)*B+b%B]+B*add2[((a/B)%B)*B+(b/B)%B]+H*add2[((a/H)%B)*B+(b/H)%B]+H*B*add2[(a/(H*B))*B+b/(H*B)];}
 int timesg(int x)const{int hi=x/pw[7],r=0;for(int i=0;i<8;i++){int a=i?x%q:0;if(i)x/=q;r+=pw[i]*ad[a][neg[ml[hi][c[i]]]];}return r;}
 int rawprod(int a,int b)const{int A[8],B[8],R[15]={};for(int i=0;i<8;i++){A[i]=a%q;a/=q;B[i]=b%q;b/=q;}for(int i=0;i<8;i++)for(int j=0;j<8;j++)R[i+j]=ad[R[i+j]][ml[A[i]][B[j]]];for(int i=14;i>=8;i--)if(R[i])for(int j=0;j<8;j++)R[i-8+j]=ad[R[i-8+j]][neg[ml[R[i]][c[j]]]];int r=0;for(int i=0;i<8;i++)r+=pw[i]*R[i];return r;}
 int rawpow(int a,int b)const{int x=1;while(b){if(b&1)x=rawprod(x,a);a=rawprod(a,a);b>>=1;}return x;}
 bool primitive(const V& f)const{if(rawpow(q,M)!=1)return false;for(int r:f)if(rawpow(q,M/r)==1)return false;return true;}
 int prod(int a,int b)const{if(!a||!b)return 0;int t=lg[a]+lg[b];return ex[t>=M?t-M:t];}
 int frob(int a,int k)const{return a?ex[(L)lg[a]*k%M]:0;}
};
struct Pattern{int i,j;L base,count;vector<pair<int,int>> free;};
struct Search{
 FF& F;int q,S,n,D;vector<uint8_t> tr;vector<V> zs;V order;vector<Pattern> pat;int patid[7][7]{};L total=0,reps=0;vector<L> seen;vector<array<uint8_t,7>> digits;
 Search(FF& f):F(f),q(f.q),S(f.S),n(f.n),D(f.D),tr(2*S),zs(D),order(D){
  int basisTr[8];for(int i=0;i<8;i++){int z=0,j=F.lg[F.pw[i]];for(int k=0;k<8;k++){z=F.add(z,F.ex[j]);j=(L)j*q%F.M;}assert(z<q);basisTr[i]=z;}
  vector<int> low(F.H),high(F.H);for(int a=0;a<F.H;a++){int x=a;for(int i=0;i<4;i++){low[a]=F.ad[low[a]][F.ml[x%q][basisTr[i]]];high[a]=F.ad[high[a]][F.ml[x%q][basisTr[i+4]]];x/=q;}}
  for(int j=0;j<S;j++){int x=F.ex[j];if(F.ad[low[x%F.H]][high[x/F.H]]==0){tr[j]=tr[j+S]=1;zs[j%D].push_back(j);}}
  iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](U a,U b){return zs[a].size()<zs[b].size();});cout<<"trace minimum "<<zs[order[0]].size()<<" max "<<zs[order.back()].size()<<" at "<<order[0]<<endl;
  assert(test(q,0));cout<<"rank two witness 1,g PASS"<<endl;
  for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){Pattern P{i,j,total,1,{}};for(int l=i+1;l<7;l++)if(l!=j)P.free.push_back({0,l});for(int l=j+1;l<7;l++)P.free.push_back({1,l});for(size_t k=0;k<P.free.size();k++)P.count*=q;patid[i][j]=pat.size();pat.push_back(P);total+=P.count;}
  seen.assign((total+63)/64,0);if(total%64)seen.back()|=~((1ull<<(total%64))-1);
  digits.resize(F.pw[7]);for(int i=0;i<F.pw[7];i++){int x=i;for(int j=0;j<7;j++){digits[i][j]=x%q;x/=q;}}
  cout<<"normalized spaces "<<total<<" bitset bytes "<<seen.size()*8<<endl;
 }
 bool test(int u,int v)const{int a=F.lg[u]%S,b=v?F.lg[v]%S:0;const uint8_t *A=tr.data()+a,*B=tr.data()+b;for(U d:order){bool hit=false;for(U j:zs[d])if(A[j]&B[j]){hit=true;break;}if(!hit)return false;}return true;}
 L normalize(int u,int v)const{
  uint8_t A[7],B[7];copy(digits[u/q].begin(),digits[u/q].end(),A);copy(digits[v/q].begin(),digits[v/q].end(),B);
  int i=0;while(i<7&&!A[i]&&!B[i])i++;assert(i<7);if(!A[i])for(int k=i;k<7;k++)swap(A[k],B[k]);
  int x=F.iv[A[i]],y=B[i];for(int k=i;k<7;k++){A[k]=F.ml[A[k]][x];B[k]=F.ad[B[k]][F.neg[F.ml[A[k]][y]]];}
  int j=i+1;while(j<7&&!B[j])j++;assert(j<7);x=F.iv[B[j]];y=A[j];for(int k=j;k<7;k++){B[k]=F.ml[B[k]][x];A[k]=F.ad[A[k]][F.neg[F.ml[B[k]][y]]];}
  const Pattern &P=pat[patid[i][j]];L mask=0,f=1;for(auto [row,l]:P.free){mask+=(row?B[l]:A[l])*f;f*=q;}return P.base+mask;
 }
 void mark(int a,int b){L id=normalize(a,b);seen[id/64]|=1ull<<(id%64);}
 void markscale(int u,int v){int U[9],V[9];for(int j=0;j<q;j++){U[j]=F.prod(j,u);V[j]=F.prod(j,v);}for(int j=0;j<q;j++)for(int k=0;k<q;k++){int a=F.add(1,F.add(U[j],V[k]));int inv=F.ex[(F.M-F.lg[a])%F.M];mark(F.prod(u,inv),F.prod(v,inv));}for(int k=0;k<q;k++){int a=F.add(u,V[k]);int inv=F.ex[(F.M-F.lg[a])%F.M];mark(inv,F.prod(v,inv));}{int inv=F.ex[(F.M-F.lg[v])%F.M];mark(inv,F.prod(u,inv));}}
 bool run(){int patidx=0;for(L wi=0;wi<seen.size();){L un=~seen[wi];if(!un){wi++;continue;}L id=wi*64+__builtin_ctzll(un);while(id>=pat[patidx].base+pat[patidx].count)patidx++;auto&P=pat[patidx];L m=id-P.base;int u=F.pw[P.i+1],v=F.pw[P.j+1];for(auto [row,l]:P.free){(row?v:u)+=(m%q)*F.pw[l+1];m/=q;}reps++;if(test(u,v)){cout<<"COVER q "<<q<<" u="<<u<<" v="<<v<<" reps="<<reps<<" index="<<id<<endl;return true;}int x=u,y=v;do{markscale(x,y);x=F.frob(x,F.p);y=F.frob(y,F.p);}while(x!=u||y!=v);assert(seen[wi]&(1ull<<(id%64)));if(reps%100000==0)cout<<"reps="<<reps<<" normalized_index="<<id<<" / "<<total<<endl;}
  for(L x:seen)assert(x==~0ull);cout<<"NO PURE COVER q="<<q<<" reps="<<reps<<" normalized="<<total<<endl;return false;}
};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):7;assert(q==7||q==9);FF F(q);Search S(F);S.run();return 0;}
