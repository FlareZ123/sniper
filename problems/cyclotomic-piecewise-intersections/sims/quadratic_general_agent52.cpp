// Exhaustive normalized-family robust off-axis maximum for two quadratic pieces.
// C++17, no libraries beyond STL. For each odd prime-power q<=241, check all
// c!=0, lambda,mu up to square scaling. A rich line must remain after deleting
// any one slope row and any one intercept column. See analytic proof for q>=243.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;

bool prime(int p){if(p<2)return false;for(int d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
vector<int> digits(int x,int p,int n){vector<int> v(n);for(int i=0;i<n;i++){v[i]=x%p;x/=p;}return v;}
int encode(const vector<int>&v,int p){int z=0;for(int i=int(v.size())-1;i>=0;i--)z=z*p+v[i];return z;}
bool divisible(vector<int> f,const vector<int>&g,int p){int k=int(g.size())-1;for(int j=int(f.size())-1;j>=k;j--){int a=f[j];for(int i=0;i<=k;i++)f[j-k+i]=(f[j-k+i]+p*p-a*g[i])%p;}for(int i=0;i<k;i++)if(f[i])return false;return true;}
vector<int> irred(int p,int n){if(n==1)return {0,1};int q=1;for(int i=0;i<n;i++)q*=p;for(int v=1;v<q;v++){if(v%p==0)continue;auto f=digits(v,p,n);f.push_back(1);bool ok=true;int pk=1;for(int k=1;k<=n/2&&ok;k++){pk*=p;for(int w=0;w<pk;w++){auto g=digits(w,p,k);g.push_back(1);if(divisible(f,g,p)){ok=false;break;}}}if(ok)return f;}abort();}
struct Field{
 int p,n,q;vector<int> f,neg,inv,chi,squares,nonsquares,fourthReps;
 vector<uint16_t> at,mt;
 Field(int p_,int n_):p(p_),n(n_),q(1){for(int i=0;i<n;i++)q*=p;f=irred(p,n);at.resize(q*q);mt.resize(q*q);neg.resize(q);inv.resize(q);chi.assign(q,-1);chi[0]=0;
  vector<vector<int>> D;for(int x=0;x<q;x++)D.push_back(digits(x,p,n));
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){
   if(n==1){at[x*q+y]=(x+y)%p;mt[x*q+y]=x*y%p;continue;}
   vector<int> a(n),b(2*n-1);for(int i=0;i<n;i++){a[i]=(D[x][i]+D[y][i])%p;for(int j=0;j<n;j++)b[i+j]=(b[i+j]+D[x][i]*D[y][j])%p;}
   for(int j=2*n-2;j>=n;j--){int t=b[j];for(int i=0;i<n;i++)b[j-n+i]=(b[j-n+i]+p*p-t*f[i])%p;}
   b.resize(n);at[x*q+y]=encode(a,p);mt[x*q+y]=encode(b,p);
  }
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){if(add(x,y)==0)neg[x]=y;if(mul(x,y)==1)inv[x]=y;}
  for(int x=1;x<q;x++)chi[mul(x,x)]=1;
  for(int x=1;x<q;x++)(chi[x]==1?squares:nonsquares).push_back(x);
  set<int> fourth;for(int x:squares)fourth.insert(mul(x,x));vector<bool> seen(q);
  for(int c=1;c<q;c++)if(!seen[c]){fourthReps.push_back(c);for(int h:fourth)seen[mul(c,h)]=true;}
 }
 inline int add(int x,int y)const{return at[x*q+y];}
 inline int mul(int x,int y)const{return mt[x*q+y];}
 inline int sub(int x,int y)const{return add(x,neg[y]);}
};
// A set of points is covered by one row and one column iff at least one of
// the two possibilities determined by its first point remains possible.
struct Cover {
 int a0=-1,b0=-1,otherA=-1,otherB=-1;bool row=true,col=true;
 bool add(int a,int b){
  if(a0<0){a0=a;b0=b;return false;}
  if(a!=a0){if(otherB<0)otherB=b;else if(b!=otherB)row=false;}
  if(b!=b0){if(otherA<0)otherA=a;else if(a!=otherA)col=false;}
  return !row&&!col;
 }
 bool robust()const{return !row&&!col;}
 pair<int,int> witness()const{if(a0<0)return {0,0};if(row)return {a0,max(0,otherB)};assert(col);return {max(0,otherA),b0};}
};
// Scan all first-piece-pair parameterizations, early return once robustness
// certified. When target=4 this is complete; target=3 may need reverse pairs.
Cover rationalScan(const Field&F,int c,int l,int m,int target){
 Cover cv;int delta=F.chi[c];
 for(int r:F.nonsquares){int ri=F.inv[F.sub(1,r)],cr=F.mul(c,r),cr2=F.mul(cr,r),a=F.sub(r,cr2),b=F.mul(l,r);
  for(int z:F.squares){int z2=F.mul(z,z),mz2=F.mul(m,z2);
   int t=F.mul(ri,F.sub(F.sub(a,F.mul(b,z)),mz2));
   if(F.chi[t]!=1||t==1)continue;
   if(target==4){int B=F.add(t,mz2);if(F.chi[B]!=delta||B==cr2)continue;}
   int x=F.inv[z],s=F.mul(F.add(1,t),x),i=F.neg[F.mul(t,F.mul(x,x))];
   if(cv.add(s,i))return cv;
  }
 }
 return cv;
}
Cover direct(const Field&F,int c,int l,int m,int target){
 int q=F.q;vector<int> f(q),cnt(q);Cover cv;
 for(int x=1;x<q;x++){int x2=F.mul(x,x);f[x]=F.chi[x]==1?x2:F.add(F.add(F.mul(c,x2),F.mul(l,x)),m);}
 for(int a=0;a<q;a++){
  fill(cnt.begin(),cnt.end(),0);for(int x=1;x<q;x++)cnt[F.sub(f[x],F.mul(a,x))]++;
  for(int b=0;b<q;b++)if(cnt[b]>=target)if(cv.add(a,b))return cv;
 }
 return cv;
}
int maxOutside(const Field&F,int c,int l,int m,int A,int B){int q=F.q;vector<int> f(q),cnt(q);int v=0;
 for(int x=1;x<q;x++){int x2=F.mul(x,x);f[x]=F.chi[x]==1?x2:F.add(F.add(F.mul(c,x2),F.mul(l,x)),m);}
 for(int a=0;a<q;a++)if(a!=A){fill(cnt.begin(),cnt.end(),0);for(int x=1;x<q;x++)cnt[F.sub(f[x],F.mul(a,x))]++;for(int b=0;b<q;b++)if(b!=B)v=max(v,cnt[b]);}return v;}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):241,lower=argc>2?atoi(argv[2]):3;long long total[3]={},fail[3]={};int last[3]={};
 vector<pair<int,int>> fields;for(int p=3;p<=limit;p+=2)if(prime(p)){int q=p;for(int n=1;q<=limit;n++,q*=p){if(q>=lower)fields.emplace_back(p,n);if(q>limit/p)break;}}
 sort(fields.begin(),fields.end(),[](auto a,auto b){int x=1,y=1;for(int i=0;i<a.second;i++)x*=a.first;for(int i=0;i<b.second;i++)y*=b.first;return x<y;});
 for(auto [p,n]:fields){Field F(p,n);int q=F.q;long long N[3]={},bad[3]={};tuple<int,int,int,int,int,int> sample[3];
  for(int c=1;c<q;c++)for(int l:vector<int>{0,1,F.nonsquares[0]}){
   vector<int> mus;if(l==0){mus={0};mus.insert(mus.end(),F.fourthReps.begin(),F.fourthReps.end());}else{mus.resize(q);iota(mus.begin(),mus.end(),0);}
   for(int m:mus){if(c==1&&l==0&&m==0)continue;int cat=m?0:F.chi[c]==1?1:2,target=cat==2?3:4;N[cat]++;
    Cover cv=rationalScan(F,c,l,m,target);
    if(!cv.robust()){
     Cover d=direct(F,c,l,m,target);
     if(target==4)assert(!d.robust());
     if(d.robust())continue;
     auto [a,b]=d.witness();int maxN=maxOutside(F,c,l,m,a,b);assert(maxN<target);
     bad[cat]++;sample[cat]={c,l,m,a,b,maxN};
    }
   }
  }
  cout<<"q="<<q<<" p="<<p<<" n="<<n<<" normalized="<<N[0]<<","<<N[1]<<","<<N[2]<<" failures="<<bad[0]<<","<<bad[1]<<","<<bad[2];
  for(int j=0;j<3;j++){total[j]+=N[j];fail[j]+=bad[j];if(bad[j]){last[j]=q;auto [c,l,m,a,b,k]=sample[j];cout<<" witness"<<j<<"=("<<c<<","<<l<<","<<m<<";"<<a<<","<<b<<";"<<k<<")";}}cout<<"\n";
 }
 cout<<"TOTAL "<<total[0]<<","<<total[1]<<","<<total[2]<<" FAIL "<<fail[0]<<","<<fail[1]<<","<<fail[2]<<" LAST "<<last[0]<<","<<last[1]<<","<<last[2]<<"\n";
}
