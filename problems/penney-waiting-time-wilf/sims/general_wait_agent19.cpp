// Exact signed cluster sums and unsigned first-crossing tail bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::cpp_int; using U=uint64_t;
struct Extensions{
    const array<U,64>&p;U full;unordered_map<U,Z> memo;
    Extensions(const array<U,64>&pp,int n):p(pp),full((U(1)<<n)-1){assert(n<64);memo.reserve(128);}
    Z count(U done){if(done==full)return 1;auto i=memo.find(done);if(i!=memo.end())return i->second;U todo=full^done;Z c=0;while(todo){U bit=todo&-todo;todo-=bit;int j=__builtin_ctzll(bit);if(!(p[j]&~done))c+=count(done|bit);}return memo.emplace(done,c).first->second;}
};
vector<int> st(vector<int> a){auto b=a;sort(b.begin(),b.end());for(int&x:a)x=lower_bound(b.begin(),b.end(),x)-b.begin();return a;}
struct Calc{
    int k,h,N;vector<int>a,order,gaps;vector<Z> fac;Z sum=0,cross=0;uint64_t paths=0;
    Calc(vector<int>aa,int hh):k(aa.size()),h(hh),N(k+h+k-2),a(aa),order(k),fac(N+1){assert(N<64);fac[0]=1;for(int i=1;i<=N;i++)fac[i]=fac[i-1]*i;iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return a[i]<a[j];});for(int d=1;d<k;d++)if(st(vector<int>(a.begin(),a.end()-d))==st(vector<int>(a.begin()+d,a.end())))gaps.push_back(d);}
    void attach(array<U,64>&p,int d){for(int i=1;i<k;i++)p[d+order[i]]|=U(1)<<(d+order[i-1]);}
    void dfs(int d,int sign,const array<U,64>&p){int n=k+d;Z c=Extensions(p,n).count(0);assert(c>0);Z z=c*(fac[N]/fac[n]);paths++;
        if(d>=h){cross+=z;return;}sum+=sign*z;for(int g:gaps){auto pp=p;attach(pp,d+g);dfs(d+g,-sign,pp);}}
    void run(){if(gaps[0]==1){ // monotone: every cluster poset a chain, signed count periodic
        for(int d=0;d<h;d++){int t=d%k;if(t==0)sum+=fac[N]/fac[k+d];else if(t==1)sum-=fac[N]/fac[k+d];}
        cross=2*(fac[N]/fac[k+h]);
    }else{array<U,64>p{};attach(p,0);dfs(0,1,p);}
    for(int x:a)cout<<char('a'+x);cout<<" "<<sum<<" "<<cross<<" "<<fac[N]<<" "<<paths<<"\n";}
};
int main(int argc,char**argv){int h=stoi(argv[1]);string s;while(cin>>s){vector<int>a;for(char x:s)a.push_back(x-'a');Calc(a,h).run();}}
