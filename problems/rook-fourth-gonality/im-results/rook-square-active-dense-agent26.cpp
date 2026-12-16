// Dense integer suffix DP, enumerating only excessive nonnegative prefixes.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int n,E,D,Z;constexpr int NEG=-30000,UNSET=-30001;
vector<int16_t> memo;vector<int> U,cur;long long profile_count=0;int maxe=0;
int divfloor(long long a,int b){return a>=0?a/b:-((-a+b-1)/b);}
int score(int w){if(w<0)return 0;int T=w/n+1,b=w%n,B=0;
 for(int i=0;i<n;++i)B+=max(0,T-i+(i>=n-b));
 int q=max(0,min(n,divfloor((long long)n*T+b,n-1))),v=B;
 for(int k=q;k<=min(n,q+1);++k)v=max(v,divfloor(2LL*k*(n*T+b)-(n-1LL)*k*k+E,2*n));
 return v;
}
int C(int g){if(g<0)return 0;int a=g/n,b=g%n,v=0;for(int i=0;i<n;++i){int t=max(0,a+(i>=n-b)+1-i);v+=t*(t+1)/2;}return v;}
int B(int d){int g=(d+n-1)/n;return max(C(g-1),C(g)-(n*g-d));}
bool feasible(int i,int z,int d){int r=n-i;return d>=r*z&&d<=r*z+n*r*(r+1)/2;}
int suf(int i,int z,int d){
 if(!feasible(i,z,d))return NEG;
 if(i==n||z<n*(i-1))return 0;
 assert(z<=Z&&0<=d&&d<=D);
 size_t ix=((size_t)i*(Z+1)+z)*(D+1)+d;int16_t &val=memo[ix];if(val!=UNSET)return val;
 int v=NEG;
 for(int q=z;q<=z+n;++q){int tail=suf(i+1,q,d-q);if(tail!=NEG)v=max(v,U[max(0,q-n*i+1)]+tail);}
 assert(v<30000);val=v;return v;
}
void emit(int d,int e){++profile_count;maxe=max(maxe,e);cout<<d<<' '<<e;for(int x:cur)cout<<' '<<x;cout<<'\n';}
void rec(int i,int z,int rem,int bound,int d){
 if(i==n){if(rem==0&&bound<0)emit(d,-bound);return;}
 if(bound<0){for(int q=z;q<=min(z+n,n*i-1);++q){if(feasible(i+1,q,rem-q)){emit(d,-bound);break;}}}
 for(int q=max(z,n*i);q<=z+n;++q){int tail=suf(i+1,q,rem-q),f=U[q-n*i+1];if(tail!=NEG&&f+tail>bound){cur.push_back(q-n*i);rec(i+1,q,rem-q,bound-f,d);cur.pop_back();}}
}
int main(int argc,char**argv){assert(argc==3);n=atoi(argv[1]);E=atoi(argv[2]);assert(n>=2&&n<=32&&0<=E&&E<=n);D=n*n*(n-2);Z=n*(2*n-3);memo.assign((size_t)n*(Z+1)*(D+1),UNSET);U.resize(Z+2);for(int w=0;w<=Z;++w)U[w+1]=score(w);
 for(int d=0;d<=D;++d){int bd=B(d);for(int z=0;z<=d/n;++z){int tail=suf(1,z,d-z),f=U[z+1];if(tail!=NEG&&f+tail>bd){cur={z};rec(1,z,d-z,bd-f,d);}}}
 cerr<<"excessive active-degree profiles "<<profile_count<<", max excess "<<maxe<<'\n';
}
