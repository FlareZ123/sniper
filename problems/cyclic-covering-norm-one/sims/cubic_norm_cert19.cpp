#include <tuple>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using V=vector<int>;
struct FF{
 int p,n,Q; V c,pows;vector<int> ex,lg;
 FF(int p_,int n_,V coefs):p(p_),n(n_),Q(1),c(coefs),pows(n+1){
  pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;Q=pows[n];
  V fac;int a=Q-1;for(int l=2;l*l<=a;l++)if(a%l==0){fac.push_back(l);while(a%l==0)a/=l;}if(a>1)fac.push_back(a);
  assert((int)c.size()==n && c[0]!=0);assert(pow(p,Q-1)==1);for(int l:fac)assert(pow(p,(Q-1)/l)!=1);
  lg.assign(Q,-1);ex.resize(Q-1);int x=1;for(int j=0;j<Q-1;j++){assert(lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);
 }
 int encode(const V &v){int z=0;for(int i=0;i<n;i++)z+=((v[i]%p+p)%p)*pows[i];return z;}
 V decode(int a){V z(n);for(int i=0;i<n;i++){z[i]=a%p;a/=p;}return z;}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++){z+=((a%p+b%p)%p)*pows[i];a/=p;b/=p;}return z;}
 int neg(int a){int z=0;for(int i=0;i<n;i++){z+=((p-a%p)%p)*pows[i];a/=p;}return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){
  int t=(i? a/pows[i-1]%p:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int mul(int a,int b){auto x=decode(a),y=decode(b);V z(2*n-1);for(int i=0;i<n;i++)for(int j=0;j<n;j++)z[i+j]+=x[i]*y[j];
  for(int i=2*n-2;i>=n;i--){int v=(z[i]%p+p)%p;for(int j=0;j<n;j++)z[i-n+j]-=v*c[j];}return encode(z);
 }
 int pow(int a,int e){int z=1;while(e){if(e&1)z=mul(z,a);a=mul(a,a);e>>=1;}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%(Q-1)]:0;}
 int inv(int a){assert(a);return ex[(Q-1-lg[a])%(Q-1)];}
 int chi(int a){return a==0?0:(lg[a]%2==0?1:-1);}
};

struct Search{
 int q,S,Q,D,classes,twistC=0,stamp=0,traceOne=-1; FF F; V scal,trace,repU,uReps,uIndex,zeroList,zeroProj,square,Dsquare,root,hit,twistX,twistY,twistNorm;vector<char> seen;
 Search(int p,int a,V c):q(1),F(p,3*a,c){for(int i=0;i<a;i++)q*=p;Q=F.Q;S=(Q-1)/(q-1);D=q%4==3?F.neg(1):F.ex[1];classes=(q%4==3?4:2)*S;hit.resize(classes,-1);
  scal.push_back(0);for(int k=0;k<q-1;k++)scal.push_back(F.ex[k*S]);
  trace.resize(Q);square.resize(Q);Dsquare.resize(Q);root.resize(Q,-1);repU.resize(Q,-1);uIndex.resize(Q,-1);
  for(int x=0;x<Q;x++){
   if(x){int l=F.lg[x];trace[x]=F.add(F.add(x,F.ex[(1LL*l*q)%(Q-1)]),F.ex[(1LL*l*q*q)%(Q-1)]);}if(trace[x]==1)traceOne=x;
   if(!trace[x]){zeroList.push_back(x);if(x&&F.lg[x]<S)zeroProj.push_back(x);}
   square[x]=F.prod(x,x);Dsquare[x]=F.prod(D,square[x]);if(F.chi(x)==1)root[square[x]]=x;
   if(repU[x]<0){int k=uReps.size();uReps.push_back(x);for(int s:scal){int y=F.add(x,s);assert(repU[y]<0);repU[y]=x;uIndex[y]=k;}}
  }
  assert(zeroList.size()==q*q&&zeroProj.size()==q+1&&uReps.size()==q*q&&traceOne>=0);
  seen.assign(S*q*q,0);
  if(q%4==3){int x0=-1,y0=1;for(int x=0;x<Q;x++)if(F.chi(F.add(square[x],1))==-1){x0=x;break;}assert(x0>=0);twistC=F.add(square[x0],1);int ci=F.inv(twistC);
   twistX.resize(Q);twistY.resize(Q);twistNorm.resize(Q);for(int x=0;x<Q;x++){twistX[x]=F.prod(x,F.prod(x0,ci));twistY[x]=F.prod(x,ci);twistNorm[x]=F.prod(x,ci);}}
 }
 int label(int x,int y){int c=F.add(square[x],F.neg(Dsquare[y]));assert(c);int l=F.lg[c]%(2*S);if(q%4==1)return l;
  if(F.chi(c)<0){x=F.add(twistX[x],twistY[y]);c=twistNorm[c];}assert(root[c]>=0);int t=F.prod(F.add(x,root[c]),F.inv(F.add(1,1)));return 2*l+(F.chi(t)<0);
 }
 int normalize(int u,int v){assert(v);int j=F.lg[v]%S;int scale=F.ex[(Q-1+j-F.lg[v])%(Q-1)];return j*q*q+uIndex[F.prod(u,scale)];}
 void mark(int u,int v){seen[normalize(u,v)]=1;for(int t:scal){int a=F.add(u,t),norm=F.add(square[a],F.neg(Dsquare[v]));assert(norm);int ni=F.inv(norm);seen[normalize(F.prod(a,ni),F.neg(F.prod(v,ni)))]=1;}}
 int test(int u,int v){++stamp;int count=0;auto record=[&](int x,int y){int l=label(x,y);if(hit[l]!=stamp){hit[l]=stamp;count++;}};
  if(!v){int x0=-1;for(int x:zeroProj)if(trace[F.prod(u,x)]==0){x0=x;break;}assert(x0>=0);for(int y=0;y<Q;y++)record(x0,y);for(int j=0;j<S;j++)record(0,F.ex[j]);}
  else{int di=F.inv(F.prod(D,v));V ys;ys.reserve(zeroList.size());for(int z:zeroList)ys.push_back(F.prod(di,z));int ct=F.prod(di,traceOne);for(int x:zeroProj){int off=F.neg(F.prod(trace[F.prod(u,x)],ct));for(int y:ys)record(x,F.add(y,off));}for(int y:zeroProj)record(0,F.prod(di,y));}
  return classes-count;
 }
 void exhaust(int expected_orbits,int expected_best){int best=test(F.ex[1],0),orbits=1;
  for(int i=0;i<S*q*q;i++)if(!seen[i]){int u=uReps[i%(q*q)],v=F.ex[i/(q*q)];mark(u,v);orbits++;best=min(best,test(u,v));}
  assert(orbits==expected_orbits&&best==expected_best&&best>0);cout<<q<<" exhaustive orbits "<<orbits<<" min missing "<<best<<endl;
 }
};

struct EE{
 FF &F;int D;using P=pair<int,int>;EE(FF &f,int d):F(f),D(d){}
 P mul(P a,P b){return {F.add(F.prod(a.first,b.first),F.prod(D,F.prod(a.second,b.second))),F.add(F.prod(a.first,b.second),F.prod(a.second,b.first))};}
 P pow(P a,long long e){P z={1,0};while(e){if(e&1)z=mul(z,a);a=mul(a,a);e>>=1;}return z;}
};
void mixed(Search &s, EE::P gen, int coset){int q=s.q,Q=s.Q,L=(Q+1)/4,J=4*s.S;long long M=1LL*Q*Q-1;EE E(s.F,s.D);vector<long long> fac;long long m=M;for(long long l=2;l*l<=m;l++)if(m%l==0){fac.push_back(l);while(m%l==0)m/=l;}if(m>1)fac.push_back(m);
 auto primitive=[&](EE::P g){if(E.pow(g,M)!=EE::P{1,0})return false;for(auto l:fac)if(E.pow(g,M/l)==EE::P{1,0})return false;return true;};
 assert(primitive(gen));vector<int>Z;
 auto x=E.pow(gen,coset),step=E.pow(gen,J);for(int j=0;j<L;j++){if(!s.trace[x.first])Z.push_back(j);x=E.mul(x,step);}
 cout<<q<<" mixed gen "<<gen.first<<","<<gen.second<<" coset "<<coset<<" size "<<Z.size()<<" L "<<L<<endl;
 if(q!=19){assert(Z.size()*Z.size()<L);return;}
 assert(L==1715&&Z.size()==64&&Z.size()*Z.size()<5*L);
 vector<int> seen(L,-1);int stamp=0,minMissing=L;
 auto test=[&](int a,int b){int count=0;++stamp;for(int x:Z)for(int y:Z){int k=(b*x-a*y)%L;if(k<0)k+=L;if(seen[k]!=stamp){seen[k]=stamp;count++;}}assert(count<L);minMissing=min(minMissing,L-count);};
 for(int b=0;b<L;b++)test(1,b);for(int b=0;b<L;b++)if(b%7==0&&b%5!=0)test(5,b);
 cout<<q<<" mixed tested "<<stamp<<" minMissing "<<minMissing<<endl;
}
int main(){
 struct Case{int q,p,a;V c;int u,v;};
 vector<Case> cases={
 {5,5,1,{2,0,1},40,21},
 {7,7,1,{2,5,3},-1,0},
 {9,3,2,{2,0,0,2,0,2},129,3},
 {11,11,1,{4,8,7},-1,0},
 {13,13,1,{2,11,3},0,0},
 {17,17,1,{12,4,14},0,0},
 {19,19,1,{9,17,4},-1,0},
 {23,23,1,{3,7,17},8418,8799},
 {25,5,2,{2,2,3,4,4,0},0,0},
 {27,3,3,{1,0,1,1,1,0,2,1,2},4449,8663},
 {29,29,1,{3,13,1},0,0},
 {31,31,1,{7,20,6},93,28657},
 {37,37,1,{20,19,35},0,0},
 {41,41,1,{30,6,3},0,0},
 {43,43,1,{24,27,35},26918,13203},
 {47,47,1,{16,25,30},0,0},
 {49,7,2,{5,5,6,6,4,0},0,0},
 {53,53,1,{21,14,29},0,0},
 {59,59,1,{57,47,28},0,0},
 {61,61,1,{55,57,13},0,0},
 {67,67,1,{26,2,31},0,0},
 {71,71,1,{60,68,6},0,0},
 {73,73,1,{62,42,14},0,0},
 {79,79,1,{11,27,32},0,0},
 {81,3,4,{2,2,2,0,0,1,1,0,1,2,0,1},0,0}
 };
 V pp;for(int q=5;q<=81;q+=2){int p=2;while(q%p)p++;int t=q;while(t%p==0)t/=p;if(t==1)pp.push_back(q);}V qs;for(auto c:cases)qs.push_back(c.q);assert(qs==pp);
 for(auto c:cases){Search s(c.p,c.a,c.c);assert(s.q==c.q);
  if(c.q==7){s.exhaust(351,30);mixed(s,{1,7},64);}
  else if(c.q==11){s.exhaust(1343,18);mixed(s,{1,17},192);}
  else if(c.q==19){s.exhaust(6879,3);mixed(s,{4321,4552},480);}
  else{int u=c.u?c.u:s.F.ex[1];assert(s.test(u,c.v)==0);cout<<c.q<<" codim-2 witness passed "<<u<<","<<c.v<<endl;}
 }
}
