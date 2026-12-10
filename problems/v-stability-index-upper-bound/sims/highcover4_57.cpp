// Uniform weighted envelope coverage for four residue classes of a cyclic count quotient.
#include <iostream>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <numeric>
#include <array>
#include <cstdint>
using namespace std;
using I=int64_t;
struct Frac{int a,b;};
bool lt(Frac x,Frac y){return I(x.a)*y.b<I(y.a)*x.b;}
struct Cut{int A;Frac lambda;};
vector<Cut> cuts(int m,int alpha,int beta){int L=m/gcd(m,alpha);vector<Cut> V;Frac best{1,1};for(int a=1;a<=L;a++){int b=-1;for(int j=0;j<a;j++)if((alpha*a-beta*j)%m==0){b=j;break;}if(b<0)continue;Frac f{b,a};if(lt(f,best)){V.push_back({a-1,f});best=f;}}return V;}
struct Pt{int s,t,z;};
using Mask=__uint128_t;
int m,alpha,beta,nlabels=3;long long tests=0,fail=0,configs=0;int maxfail=50;
Mask rot(Mask z,int j){if(!j)return z;return ((z>>j)|(z<<(m-j)))&((Mask(1)<<m)-1);}
int pop(Mask z){return __builtin_popcountll((uint64_t)z)+__builtin_popcountll((uint64_t)(z>>64));}
vector<Pt> irreducible(int A,int B){vector<Pt> pts;for(int s=0;s<=A;s++)for(int t=0;t<=B;t++){int z=(alpha*s+beta*t)%m;bool good=true;for(int a=0;a<=s&&good;a++)for(int b=0;b<=t;b++)if((a||b)&&(alpha*a+beta*b)%m==0){good=false;break;}if(good)pts.push_back({s,t,z});}return pts;}
bool cover(const vector<Pt>&P,Frac l,Frac u,int r){
 vector<array<int,3>> V;for(auto p:P)V.push_back({u.b*p.s+u.a*p.t,l.a*p.s+l.b*p.t,p.z});sort(V.begin(),V.end());
 int Xweight=l.b-l.a,Yweight=u.b-u.a;I bound=I(r)*(I(l.b)*u.b-I(l.a)*u.a);
 vector<Mask> covered(m*m);Mask full=(Mask(1)<<m)-1;int missing=m*m*m;
 for(int i=0;i<(int)V.size();){int x=V[i][0],j=i;while(j<(int)V.size()&&V[j][0]==x)j++;I rem=bound-I(x)*Xweight;if(rem<0)break;int ymax=rem/Yweight;Mask S=0;for(int k=0;k<j;k++)if(V[k][1]<=ymax)S|=Mask(1)<<V[k][2];i=j;
 if(pop(S)<2&&m>1)continue;
 for(int a=0;a<m;a++)if((S>>a)&1){Mask T=rot(S,a);for(int x=0;x<m;x++)if((T>>x)&1)for(int y=0;y<m;y++)if((T>>y)&1){int i=x*m+y;Mask newbits=T&~covered[i];missing-=pop(newbits);covered[i]|=T;}}
 if(!missing)return true;
 }
 if(missing){if(fail<maxfail){int x=0;while(covered[x]==full)x++;int y=0;while((covered[x]>>y)&1)y++;cout<<"FAIL m="<<m<<" a="<<alpha<<" b="<<beta<<" r="<<r<<" l="<<l.a<<"/"<<l.b<<" u="<<u.a<<"/"<<u.b<<" missing="<<missing<<" pair="<<x<<","<<y<<"\n"<<flush;}return false;}return true;
}
void run(int M){m=M;set<pair<int,int>>seen;for(alpha=0;alpha<m;alpha++)for(beta=0;beta<m;beta++){if(gcd(gcd(m,alpha),beta)!=1)continue;pair<int,int> key={alpha,beta};for(int x=1;x<m;x++)if(gcd(m,x)==1){key=min(key,{alpha*x%m,beta*x%m});key=min(key,{beta*x%m,alpha*x%m});}if(!seen.insert(key).second)continue;configs++;
 auto A=cuts(m,alpha,beta),B=cuts(m,beta,alpha);for(auto a:A)for(auto b:B){auto P=irreducible(a.A,b.A);set<int>Z;int r=0;for(auto p:P){Z.insert(p.z);r=max(r,p.s+p.t);}if((int)Z.size()!=m)continue;tests++;if(!cover(P,a.lambda,b.lambda,r))fail++;}}
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):7;if(lo<2||hi>=128)return 2;for(int M=lo;M<=hi;M++){long long t=tests,f=fail,c=configs;run(M);cerr<<"m="<<M<<" configs="<<configs-c<<" tests="<<tests-t<<" fails="<<fail-f<<"\n"<<flush;}}
