// Independent exact-cover verification (Agent 25).
// g++ -O3 -std=c++17 cylinder-exact-cover-agent25.cpp -o /tmp/cyl && /tmp/cyl
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
using I=uint64_t;
struct Result { int opt=-2; I ways=0,fullOdd=0; };
struct Solver {
  int m,n,N; bool strong; U full; std::vector<U> adj; std::vector<int> need;
  std::vector<std::vector<U>> classes; std::vector<Result> memo;
  Solver(int m_,int n_,bool st):m(m_),n(n_),N(m*n),strong(st),full((U(1)<<N)-1),adj(N),need(N),classes(N),memo(size_t(full)+1) {
    assert(N<=22 && m>=3 && n>=1);
    for(int y=0;y<n;++y) for(int x=0;x<m;++x){int v=y*m+x;
      adj[v]=(U(1)<<(y*m+(x+1)%m))|(U(1)<<(y*m+(x+m-1)%m));
      if(y)adj[v]|=U(1)<<(v-m); if(y+1<n)adj[v]|=U(1)<<(v+m);
      int d=__builtin_popcount(adj[v]);need[v]=strong?(d+1)/2:d/2;
    }
    for(U s=1;s<=full;++s){
      bool valid=true;for(U a=s;a;a&=a-1){int v=__builtin_ctz(a);if(__builtin_popcount(adj[v]&s)<need[v]){valid=false;break;}}
      if(!valid)continue;
      U seen=0,todo=s&-s;while(todo){U bit=todo&-todo;todo^=bit;seen|=bit;todo|=adj[__builtin_ctz(bit)]&s&~seen;}
      if(seen==s)classes[__builtin_ctz(s)].push_back(s);
    }
    for(auto& cs:classes)std::sort(cs.begin(),cs.end(),[](U a,U b){return __builtin_popcount(a)<__builtin_popcount(b);});
    memo[0]={0,1,0};
  }
  Result solve(U s){auto& out=memo[s];if(out.opt!=-2)return out;out={-1,0,0};int j=__builtin_ctz(s);
    for(U c:classes[j]) if((s&c)==c){Result r=solve(s^c);if(r.opt<0)continue;int z=r.opt+1;I f=r.fullOdd;
      for(int y=1;y<n;y+=2)if(((c>>(y*m))&((1u<<m)-1))==((1u<<m)-1)){f=r.ways;break;}
      if(z>out.opt)out={z,r.ways,f};else if(z==out.opt){out.ways+=r.ways;out.fullOdd+=f;}}
    return out;
  }
};
I power(I a,int b){I r=1;while(b--)r*=a;return r;}
I tiling(int n,int p){I a=1,b=1;for(int i=2;i<=n;++i){I c=b+p*a;a=b;b=c;}return b;}
int exact_m(int m,int n){if(n==1)return m/2;if(m==3)return n;return (m/2)*(n/2)+(n%2);}
int exact_a(int m,int n){if(n==1)return m/2;if(m==3)return n==2?3:n;return n%2?(m/2)*((n+1)/2)+1:(m/2)*(n/2+1)+(m%2);}
I majority_count(int m,int n){if(m==3)return 1;int p=m%2?m:2;if(n==1)return p;if(m<=5)return tiling(n,p);return power(p,n/2)*(n%2?n/2+1:1);}
I ordinary_count(int m,int n){if(n==1)return m==3?1:(m%2?m:2);if(n==2){I f=0,g=1;for(int i=0;i<m-1;++i){I h=f+g;f=g;g=h;}return 2*f+g+2*(m%2==0);}if(m==3)return n==3?23:(n==4?19:16);if(m%2==0){if(m==4)return 4*tiling(n-2,2);return power(2,n/2+1)*(n%2?n/2:1);}if(n%2==0)return m;return 0;}
int main(){for(int m=3;m<=10;++m)for(int n=1;n<=7;++n){if(m*n>22)continue;for(bool st:{true,false}){Solver s(m,n,st);auto r=s.solve(s.full);int exp=st?exact_m(m,n):exact_a(m,n);I w=st?majority_count(m,n):ordinary_count(m,n);assert(r.opt==exp);if(w)assert(r.ways==w);if(!st && m>=5 && m%2 && n==3)assert(r.fullOdd==4*I(m)*m);std::cout<<m<<" "<<n<<" "<<(st?"M":"A")<<" "<<r.opt<<" "<<r.ways<<" "<<r.fullOdd<<"\n"<<std::flush;}}}
