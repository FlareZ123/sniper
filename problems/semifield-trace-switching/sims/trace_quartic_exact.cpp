// Exact finite-field census of full-support degree-four nonvanishing trace
// polynomials, using the R_m root and central-alias equation. No sampling.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
I mod(I a,I m){a%=m;return a<0?a+m:a;}
I egcd(I a,I b,I &x,I &y){if(!b){x=1;y=0;return a;}I u,v,g=egcd(b,a%b,u,v);x=v;y=u-(a/b)*v;return g;}
I inverse(I a,I m){I x,y;assert(egcd(a,m,x,y)==1);return mod(x,m);}
vector<I> factors(I n){vector<I> f;for(I d=2;d*d<=n;d++)if(n%d==0){f.push_back(d);while(n%d==0)n/=d;}if(n>1)f.push_back(n);return f;}
struct Field{
 int p,n,Q; I M; vector<int> powp,poly,ex,lg; vector<uint8_t> tr; vector<vector<int>> ad;
 Field(int p_,int n_,int q):p(p_),n(n_){powp={1};for(int i=1;i<=n;i++)powp.push_back(powp.back()*p);Q=powp[n];M=Q-1;
  // Search for a primitive monic polynomial. If X has order Q-1 in the
  // quotient, its Q-1 distinct nonzero powers exhaust the quotient;
  // every nonzero element is invertible, so this also certifies a field.
  auto fs=factors(M);int code=0;for(int a=1;a<Q;a++){
   if(a%p==0)continue;poly.resize(n);for(int i=0,t=a;i<n;i++,t/=p)poly[i]=t%p;
   if(power(p,M)!=1)continue;bool ok=true;for(I d:fs)if(power(p,M/d)==1){ok=false;break;}if(ok){code=a;break;}}
  assert(code);ex.resize(M);lg.assign(Q,-1);int x=1;for(I e=0;e<M;e++){assert(x&&lg[x]==-1);ex[e]=x;lg[x]=e;x=mulX(x);}assert(x==1);
  // Encode the trace values by actual elements of the unique subfield.
  vector<int> sub{0};I N=M/(q-1);for(int i=0;i<q-1;i++)sub.push_back(ex[i*N]);vector<int> sidx(Q,-1);for(int i=0;i<q;i++)sidx[sub[i]]=i;
  ad.assign(q,vector<int>(q));for(int i=0;i<q;i++)for(int j=0;j<q;j++){ad[i][j]=sidx[add(sub[i],sub[j])];assert(ad[i][j]>=0);}
  tr.resize(M);for(I e=0;e<M;e++){
   I e1=e*q%M,e2=e1*q%M,e3=e2*q%M;
   int t;if(q==p)t=(ex[e]%p+ex[e1]%p+ex[e2]%p+ex[e3]%p)%p;
   else t=add(add(ex[e],ex[e1]),add(ex[e2],ex[e3]));
   assert(sidx[t]>=0);tr[e]=sidx[t];
  }
  cout<<"field p="<<p<<" n="<<n<<" primitive polynomial lower coefficient code="<<code<<flush;
 }
 int add(int a,int b)const{int s=0;for(int i=0;i<n;i++,a/=p,b/=p)s+=((a%p+b%p)%p)*powp[i];return s;}
 int addconst(int a,int b)const{return a-a%p+(a%p+b)%p;}
 int mulX(int a)const{int c=a/powp[n-1];a=(a%powp[n-1])*p;if(!c)return a;int s=0;for(int i=0;i<n;i++,a/=p)s+=((a%p+(p-(c*poly[i])%p))%p)*powp[i];return s;}
 int mul(int a,int b)const{int s=0;for(int i=0;i<n;i++,b/=p){int c=b%p;if(c){int t=0,z=a;for(int j=0;j<n;j++,z/=p)t+=(c*(z%p)%p)*powp[j];s=add(s,t);}a=mulX(a);}return s;}
 int power(int a,I e)const{int x=1;while(e){if(e&1)x=mul(x,a);e>>=1;if(e)a=mul(a,a);}return x;}
 int eval(const vector<int>& co,I zlog)const{int v=0;for(int i=(int)co.size()-1;i>=0;i--){if(v)v=ex[(lg[v]+zlog)%M];v=addconst(v,co[i]);}return v;}
};
void census(int p,int h){
 int q=1;for(int i=0;i<h;i++)q*=p;assert(q<64&&p%2);Field f(p,4*h,q);I M=f.M,Q=f.Q,N=M/(q-1),aCount=M/(q+1),H=(q-1)/(p-1);int m=(p-1)/2;
 vector<vector<int>> bin(p,vector<int>(p));for(int i=0;i<p;i++){bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=(bin[i-1][j-1]+bin[i-1][j])%p;}
 vector<int> R(m),P(m+1);for(int j=0;j<m;j++)R[j]=bin[m+1][m-j]*bin[m-1][j]%p;for(int j=0;j<=m;j++)P[j]=bin[m][j]*bin[m][j]%p;
 I E=mod(-I(q-1)*(q+2)*(I(q)*q+1)/2,M),g=gcd(E,M),dmod=M/g;
 uint64_t full=(uint64_t(1)<<q)-1;I roots=0,eligible=0,reps=0,miss=0,maxsteps=0;
 // Projective points are powers j=0,...,N-1. A fixed coprime stride
 // is merely a permutation to accelerate complete coverage detection.
 I stride=37;while(gcd(stride,N)!=1)stride++;
 I s1=I(q-1)*stride%M,s2=(I(q)*q-1)*stride%M,s3=(I(q)*q*q-1)*stride%M;
 for(I z=0;z<M;z++)if(f.eval(R,z)==0){roots++;int pv=f.eval(P,z);assert(pv);I ul=H*f.lg[pv]%M,rhs=mod((I(q)*q*q-1)*ul,M);if(rhs%g)continue;eligible++;
  I d=(rhs/g)*inverse(E/g,dmod)%dmod;assert(mod(E*d,M)==rhs);
  for(I a=0;a<aCount;a++){reps++;I c=mod(z+(q+1)*d-q*a,M);I t1=a,t2=d,t3=c;uint64_t mask=0;I j=0;
   for(;j<N;j++){
    int v=f.ad[f.ad[f.tr[t1]][f.tr[t2]]][f.tr[t3]];mask|=uint64_t(1)<<v;if(mask==full)break;
    t1+=s1;if(t1>=M)t1-=M;t2+=s2;if(t2>=M)t2-=M;t3+=s3;if(t3>=M)t3-=M;
   }
   maxsteps=max(maxsteps,j+1);if(mask!=full){miss++;cout<<"\nCOUNTERCANDIDATE q="<<q<<" logs(z,a1,a2,a3)="<<z<<","<<a<<","<<d<<","<<c<<" attained-mask="<<mask<<flush;}
  }
 }
 cout<<" q="<<q<<" roots="<<roots<<" eligible="<<eligible<<" reps="<<reps<<" missing="<<miss<<" maxsteps="<<maxsteps<<endl;
}
int main(int argc,char**argv){if(argc==3){census(atoi(argv[1]),atoi(argv[2]));return 0;}for(int p:{5,7,13,17,19,23,29,31,37,41})census(p,1);for(int p:{5,7})census(p,2);}
