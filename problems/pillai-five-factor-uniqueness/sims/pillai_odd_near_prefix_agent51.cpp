
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=__uint128_t;using L=uint64_t;using Z=boost::multiprecision::cpp_int;
const L SL=2000000;vector<bool> isp(SL+1,true);vector<L> ps;
void init(){isp[0]=isp[1]=false;for(L p=2;p<=SL;++p)if(isp[p]){ps.push_back(p);if(p<=SL/p)for(L q=p*p;q<=SL;q+=p)isp[q]=false;}}
bool prime(L n){if(n<=SL)return isp[n];for(L p:ps){if(p>n/p)return true;if(n%p==0)return false;}throw runtime_error("prime bound");}
L nextp(L n){if(n<SL){auto t=upper_bound(ps.begin(),ps.end(),n);if(t!=ps.end())return *t;}for(L v=(n+1)|1;v>n;v+=2)if(prime(v))return v;throw runtime_error("nextp");}
U gc(U a,U b){while(b){U t=a%b;a=b;b=t;}return a;}bool compat(L A,L B,L p){return B%p&&gc(U(122)*A,2*U(p)-1)==1;}
L narrow(U v){if(v>UINT64_MAX)throw runtime_error("overflow");return L(v);}
bool ratio_test(L B,U CA,L q,int r){Z a=B,b=CA;for(int i=0;i<r;++i){a*=2*Z(q)-1;b*=q;}return a<b;}
array<L,4> path;L total=0,wide=0,res=0;
void dfs(L A,L B,int r,L prev){U CA=U(122)*A,T=U(B)<<r;if(T<=CA||gc(122,B)!=1)return;U D=T-CA;L lo=narrow(max(U(prev)+1,(U(B)<<(r-1))/D+1)),hi=narrow((r*(U(B)<<(r-1))-1)/D);if(lo>hi||!ratio_test(B,CA,lo,r))return;L a=lo,b=hi;while(a<b){L m=a+(b-a+1)/2;if(ratio_test(B,CA,m,r))a=m;else b=m-1;}hi=a;L q=lo-1;Z Q=1,R=1;for(int i=0;i<r;++i){do{q=nextp(q);}while(!compat(A,B,q));if(i==0&&q>hi)return;Q*=q;R*=2*Z(q)-1;}if(Z(B)*R>=Z(CA)*Q)return;
if(r==3){++total;if(hi-lo+1>1000000){++wide;L h=narrow(D/2);if(U(B)>U(h)*h){++res;cout<<path[0]<<" "<<path[1]<<" "<<path[2]<<" "<<path[3]<<" "<<A<<" "<<B<<" "<<h<<" "<<lo<<" "<<hi<<"\n";}}return;}
for(L p=nextp(lo-1);p<=hi;p=nextp(p))if(compat(A,B,p)){path[7-r]=p;dfs(narrow(U(A)*p),narrow(U(B)*(2*U(p)-1)),r-1,p);}}
int main(){init();path[0]=17;dfs(17,33,6,17);cerr<<total<<" "<<wide<<" "<<res<<"\n";}
