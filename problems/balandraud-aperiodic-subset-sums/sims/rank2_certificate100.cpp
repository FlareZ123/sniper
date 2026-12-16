// Exact rank-two greedy affine extraction; C++17, no external libraries.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std; using I=long long;
I F(I m){return 1+(m+1)*(m+1)/4;}
I cd(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
I isqrt(I v){assert(v>=0);I l=0,r=1;while(r*r<=v)r*=2;while(r-l>1){I mid=(l+r)/2;if(mid*mid<=v)l=mid;else r=mid;}return l;}
I fmax_(I v){if(v<1)return -1;I a=isqrt(4*v)-1;while(F(a+1)<=v)++a;while(F(a)>v)--a;return a;}
I Q(I c,I L){I k=c/L,r=c%L;return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1);}
I cheapg(I x){return max(2LL,x-2*(isqrt(4*x-1)-1));}
I step(I z,I x,I g,I i){assert(z>=1&&x>=1&&g>=2);I d=4*z+g-2;I gain=max({min(cd(z+1,2),cd(x+2,4)), z<=x+1?cd(z*(x-z+1),x):0, cd(8*g*z*z,d*d)});return max(z+gain,F(i+1));}
struct Div{I h,q,a,p2;};
vector<Div> getdivs(I m,I M){vector<I> hh;for(I d=1;d*d<=M;d++)if(M%d==0){if(d>=2&&d<M)hh.push_back(d);if(M/d!=d&&M/d<M)hh.push_back(M/d);}vector<Div> ds;for(I h:hh){I q=M/h,p2=max(1LL,4/(q&-q));assert(h%p2==0);I a=min(h/p2-1,fmax_(min(h-1,(F(m)-1)/q)));if(a>=0)ds.push_back({h,q,a,p2});}return ds;}
I maxa(const vector<Div>&ds){I a=0;for(auto d:ds)a=max(a,d.a);return a;}
I exactg(I env,I u,const vector<Div>&ds){I g=env;for(auto d:ds){I cap=d.a+min(u,d.a);g=min(g,d.h*max(1LL,cd(max(0LL,env-cap),d.h)));}return max(2LL,g);}
bool impossible(I m,I M,I b,const vector<Div>& ds){for(auto d:ds){I h=d.h,q=d.q,p2=max(2LL,d.p2);if(h%p2)continue;I amax=min(d.a,h/p2-1),L=h/p2;for(I a=0;a<=amax;a++){I c=max(0LL,m-b-a),z=Q(c,L);if(z>=q)continue;I N=max(3*M/4,h*z+(q-z)*max(F(a),h-h/p2));if(N<F(m))return false;}}return true;}
// All u in [ulo,uhi] of parity m, seed ell from paired orbits. Use the
// smallest remaining signed envelope (ulo) and largest origin cap (uhi).
bool cross_interval(I m,I M,I ulo,I uhi,I ell,I budget,const vector<Div>&ds){
 assert(ell<=(m-uhi)/2&&ell<=budget);
 I z=ell?max(F(ell),ell>=2?3+ell*(ell-1)/2:ell+1):1;
 for(I i=ell;i<budget&&4*z<=M;i++){
   I j=i-ell,del=min(ulo+ell,j),env=m+ulo-2*del-2*((j-del)/2),x=m-i;
   z=step(z,x,exactg(env,uhi,ds),i);
 }
 return 4*z>M;
}
I testedIntervals=0,failedProfiles=0;
bool cover(I m,I M,I ulo,I uhi,I budget,const vector<Div>&ds){
 if(ulo>uhi)return true;
 testedIntervals++;
 // Try the unseeded recurrence and a few strategic seeds; the leaf
 // explores all admissible seeds. A successful interval covers all its u.
 I k=min((m-uhi)/2,budget);
 if(cross_interval(m,M,ulo,uhi,0,budget,ds))return true;
 if(ulo==uhi){for(I ell=1;ell<=k;ell++)if(cross_interval(m,M,ulo,uhi,ell,budget,ds))return true;failedProfiles++;return false;}
 for(I ell:{k/4,k/2,3*k/4,k})if(ell>0&&cross_interval(m,M,ulo,uhi,ell,budget,ds))return true;
 I mid=ulo+2*((uhi-ulo)/4);
 bool left=cover(m,M,ulo,mid,budget,ds),right=cover(m,M,mid+2,uhi,budget,ds);
 return left&&right;
}
int main(){
 I last=109;for(I m=110;m<5000;m++){
   I z=1,b=2*m/7;
   assert(2*F(m-b+1)>=F(m)); // generation before each step
   for(I i=0;i<b&&3*z<=F(m)-1;i++)z=step(z,m-i,cheapg(m-i),i);
   if(3*z<=F(m)-1)last=m;
 }
 cout<<"universal last failure "<<last<<"\n";
 I rows=0,pass=0,res=0,maxm=0,maxM=0;map<I,I> by_m;
 for(I m=4;m<=last;m++){
   I low=cd(max({0LL,F(m-1)+1,4*(m+1)}),4)*4,high=4*(F(m)-1)/3;
   for(I M=low;M<=high;M+=4){rows++;auto ds=getdivs(m,M);I amax=maxa(ds);
     // Exact monotone lift budget, then truncate by guaranteed generation.
     I lo=-1,hi=m+1;while(hi-lo>1){I mid=(lo+hi)/2;if(impossible(m,M,mid,ds))lo=mid;else hi=mid;}
     I budget=min(lo,m-amax);budget=min(budget,m-1);
     // No sign-invariance occupancy restriction: check every u of parity m.
     bool ok=budget>=0&&cover(m,M,m%2,m,budget,ds);
     if(ok)pass++;else{res++;by_m[m]++;maxm=max(maxm,m);maxM=max(maxM,M);}
   }
   if(m%50==0)cerr<<"m="<<m<<" rows="<<rows<<" pass="<<pass<<" residual="<<res<<"\n";
 }
 cout<<"rows "<<rows<<" pass "<<pass<<" residual "<<res<<" maxm "<<maxm<<" maxM "<<maxM<<" intervals "<<testedIntervals<<" failed u leaves "<<failedProfiles<<"\n";
 for(auto [m,c]:by_m)cout<<m<<":"<<c<<" ";cout<<"\n";return 0;
}
