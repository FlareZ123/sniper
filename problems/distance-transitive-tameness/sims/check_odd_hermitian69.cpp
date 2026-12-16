// Exact finite residual for odd Hermitian pairing covers, Agent69.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <stdexcept>
#include <vector>
using namespace std;
using Mask=__uint128_t;
void req(bool b,const char* s){if(!b)throw runtime_error(s);}
bool prime(int p){if(p<2)return false;for(int d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
pair<int,int> primepower(int q){for(int p=3;p<=q;p+=2)if(prime(p)){int n=q,f=0;while(n%p==0){n/=p;f++;}if(n==1)return {p,f};}return {0,0};}
struct Field{
 int q,p,f,D,gen;vector<vector<int>> dig,ad,mu;vector<int> neg,sq,log,inv,poly;
 int enc(const vector<int>& v) const{int n=0;for(int k=f-1;k>=0;k--)n=n*p+(v[k]%p+p)%p;return n;}
 int rawmul(int i,int j,const vector<int>& P)const{vector<int> z(2*f-1);for(int a=0;a<f;a++)for(int b=0;b<f;b++)z[a+b]+=dig[i][a]*dig[j][b];for(int k=2*f-2;k>=f;k--){int t=(z[k]%p+p)%p;for(int j=0;j<f;j++)z[k-f+j]-=t*P[j];}return enc(z);}
 int rawpow(int a,int n,const vector<int>& P)const{int x=1;while(n){if(n&1)x=rawmul(x,a,P);n/=2;if(n)a=rawmul(a,a,P);}return x;}
 Field(int q_):q(q_){auto pf=primepower(q);p=pf.first;f=pf.second;req(p>0,"not odd prime power");dig.resize(q,vector<int>(f));for(int i=0;i<q;i++){int x=i;for(int k=0;k<f;k++){dig[i][k]=x%p;x/=p;}}
 for(int c=1;c<q;c++){if(c%p==0)continue;bool ok=true;for(int x=1;x<q;x++)if(rawpow(x,q-1,dig[c])!=1){ok=false;break;}if(ok){poly=dig[c];break;}}req(!poly.empty(),"field construction failed");
 ad.resize(q,vector<int>(q));mu=ad;neg.resize(q);sq.resize(q);inv.resize(q);for(int i=0;i<q;i++){vector<int> z=dig[i];for(int& x:z)x=-x;neg[i]=enc(z);for(int j=0;j<q;j++){for(int k=0;k<f;k++)z[k]=dig[i][k]+dig[j][k];ad[i][j]=enc(z);mu[i][j]=rawmul(i,j,poly);if(mu[i][j]==1)inv[i]=j;}sq[i]=mu[i][i];if(i)req(inv[i]!=0,"missing inverse");}
 vector<int> square(q);for(int x:sq)square[x]=1;D=0;for(int x=1;x<q;x++)if(!square[x]){D=x;break;}req(D>0,"no nonsquare");
 gen=0;for(int g=2;g<q;g++){vector<int> l(q,-1);int x=1,j=0;for(;j<q-1&&l[x]<0;j++){l[x]=j;x=mu[x][g];}if(j==q-1&&x==1){gen=g;log=l;break;}}req(gen>0,"no generator");}
 int add(int a,int b)const{return ad[a][b];}int sub(int a,int b)const{return ad[a][neg[b]];}int mul(int a,int b)const{return mu[a][b];}int div(int a,int b)const{req(b!=0,"division by zero");return mu[a][inv[b]];}
 int norm(int x,int y)const{return sub(sq[x],mul(D,sq[y]));}
 pair<int,int> prod(pair<int,int>a,pair<int,int>b)const{return {add(mul(a.first,b.first),mul(D,mul(a.second,b.second))),add(mul(a.first,b.second),mul(a.second,b.first))};}
 pair<int,int> conj(pair<int,int>a)const{return {a.first,neg[a.second]};}
 pair<int,int> recip(pair<int,int>a)const{int n=norm(a.first,a.second);return {div(a.first,n),div(neg[a.second],n)};}
 int cls(pair<int,int>a,int r)const{int n=norm(a.first,a.second);req(n!=0,"zero class");return log[n]%r;}
};
struct Case{
 const Field& F;int q,r;vector<Mask> good;vector<int> four;vector<pair<int,int>> circles;
 Case(const Field& f,int r_):F(f),q(f.q),r(r_),good(q*q){req(r<128,"mask overflow");int two=F.add(1,1),four=F.mul(two,two);for(int P=0;P<q;P++)for(int R=1;R<q;R++){Mask mask=0;for(int m=1;m<q;m++){int x=F.sub(F.sub(P,R),m),delta=F.sub(F.sq[x],F.mul(four,F.mul(R,m)));if(!delta||F.log[delta]%2)mask|=Mask(1)<<(F.log[m]%r);}good[P*q+R]=mask;}
 for(int u=1;u<q;u++)for(int v=0;v<q;v++)circles.push_back({u,v});}
 Mask mask(pair<int,int>a,pair<int,int>e)const{auto C=F.prod(a,F.conj(e));C.first=F.add(C.first,1);int P=F.norm(C.first,C.second),two=F.add(1,1),R=F.mul(F.mul(two,two),F.mul(a.first,e.first));req(R!=0,"zero trace in circle");return good[P*q+R];}
 bool selector()const{Mask got=0;for(int x=0;x<q;x++)for(int y=1;y<q;y++)if(F.norm(x,y)==1){int m=F.norm(F.sub(1,x),y);req(m!=0,"zero selector");got|=Mask(1)<<(F.log[m]%r);}return got==(Mask(1)<<r)-1;}
 // For every normalized row a=(1,y), count all exact slice edges by target
 // class and column class. Scalar a=k*(1,y), e'=k*e preserves P,R.
 // Squaring is bijective on the odd quotient: every scalar class occurs.
 vector<int> mindeg()const{vector<int> mn(r,q*q);for(int y=0;y<q;y++){pair<int,int>a={1,y};int ca=F.cls(a,r);vector<int> cnt(r*r),tot(r);for(auto e:circles){int ce=F.cls(e,r);Mask m=mask(a,e);while(m){int j;uint64_t lo=(uint64_t)m;if(lo)j=__builtin_ctzll(lo);else j=64+__builtin_ctzll((uint64_t)(m>>64));m&=m-1;cnt[j*r+ce]++;tot[j]++;}}
 for(int t=0;t<r;t++)for(int k=0;k<r;k++)for(int sig:{-1,1}){if((r+ca+k+sig*t)%r==0)continue;int forbidden=(r+k+sig*t)%r;mn[t]=min(mn[t],tot[t]-cnt[t*r+forbidden]);}}
 // Check both orientations explicitly: swapping sides exchanges the two
 // exclusions, but conjugation preserves the target norm class.
 return mn;}
};
int main(int argc,char**argv){int lo=3,hi=143;if(argc==3){lo=atoi(argv[1]);hi=atoi(argv[2]);}req(lo>=3&&hi<=143,"range outside finite certificate");int cases=0,sel=0,dense=0;for(int q=lo;q<=hi;q++){if(q%2==0||!primepower(q).first)continue;vector<int> rs;for(int r=3;r<q;r+=2)if((q-1)%r==0)rs.push_back(r);if(rs.empty())continue;Field F(q);for(int r:rs){cases++;Case c(F,r);if(c.selector()){sel++;cout<<q<<" "<<r<<" selector\n";continue;}auto mn=c.mindeg();
 int M=q*(q-1)*(r-1)/r,S=(q-1)*(r-1)/r,need=(M+S+1)/2;int m=*min_element(mn.begin(),mn.end());req(m>=need,"minimum degree below threshold");dense++;cout<<q<<" "<<r<<" min_both="<<m<<" need="<<need<<" PASS\n";cout.flush();}}
 cout<<"TOTAL cases="<<cases<<" selector="<<sel<<" dense="<<dense<<"\n";}
