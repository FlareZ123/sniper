// Exact specialised content-order degree-space and KLR upper-bound census.
// g++ -O3 -march=native -fopenmp -std=c++20 graded_order45.cpp -o graded_order45
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <deque>
#include <string>
#include <numeric>
#include <fstream>
#include <map>
#include <omp.h>
using namespace std;
using U=uint32_t;using W=uint64_t;
struct F { W u=0,v=0; };
F add(F a,F b){return {((a.u^b.u)&~(a.v|b.v))|(a.v&b.v),((a.v^b.v)&~(a.u|b.u))|(a.u&b.u)};}
F neg(F a){return {a.v,a.u};}
struct R3 {
    int n,m,rank=0; vector<vector<F>> rows;
    R3(int n):n(n),m((n+63)/64),rows(n){}
    bool insert(vector<F> v){for(int h=m-1;h>=0;){W x=v[h].u|v[h].v;if(!x){h--;continue;}int k=63-__builtin_clzll(x),p=h*64+k;assert(p<n);bool b=(v[h].v>>k)&1;if(rows[p].empty()){if(b)for(auto& x:v)x=neg(x);v.resize(h+1);rows[p]=move(v);rank++;return true;}for(int j=0;j<=h;j++)v[j]=add(v[j],b?rows[p][j]:neg(rows[p][j]));}return false;}
    bool insert_small(const vector<F>& v){auto a=v;a.resize(m);return insert(move(a));}
};
struct Sector {int n,c,K;string w;vector<int> H; vector<vector<int>> p;};
struct Result {string w;int c,K,rank=0,upper=0,mix=0,updates=0;vector<int> h,quot;};
struct Order {
    int c,K;U M;vector<U> pow3;vector<vector<U>> r;vector<int> e,ver;deque<pair<int,int>> jobs;deque<vector<U>> pending;vector<vector<int>> Y;int updates=0;
    Order(const Sector& s):c(s.c),K(s.K),pow3(K+2,1),r(c,vector<U>(c)),e(c,K),ver(c){for(int j=1;j<=K+1;j++)pow3[j]=3*pow3[j-1];M=pow3[K+1];for(int i=0;i<c;i++)r[i][i]=pow3[K];for(int j=0;j<s.n;j++){vector<int> y(c);for(int i=0;i<c;i++)y[i]=3*(s.p[i][j]-s.p[0][j]);if(all_of(y.begin(),y.end(),[](int a){return a==0;}))continue;auto ny=y;for(int &a:ny)a=-a;if(find(Y.begin(),Y.end(),y)==Y.end()&&find(Y.begin(),Y.end(),ny)==Y.end())Y.push_back(move(y));}}
    inline U mod(uint64_t a)const{return a%M;}
    inline U mulsmall(U a,int b)const{if(b>=0)return mod(uint64_t(a)*b);U x=mod(uint64_t(a)*(-b));return x?M-x:0;}
    int val(U a)const{assert(a);int z=0;while(a%3==0){a/=3;z++;}return z;}
    U inv(U a)const{int64_t t=0,newt=1,b=M,newb=a;while(newb){int64_t q=b/newb;int64_t w=t-q*newt;t=newt;newt=w;w=b-q*newb;b=newb;newb=w;}assert(b==1);if(t<0)t+=M;return U(t);}
    void sub(vector<U>&v,const vector<U>&b,U a,int i)const{v[i]=0;for(int j=i+1;j<c;j++){U w=mod(uint64_t(a)*b[j]);v[j]=v[j]>=w?v[j]-w:v[j]+M-w;}}
    void insert(vector<U> v,int start=0){for(int i=start;i<c;i++)if(v[i]){int z=val(v[i]);if(z<e[i]){U q=inv(v[i]/pow3[z]);for(int j=i;j<c;j++)v[j]=mod(uint64_t(v[j])*q);assert(v[i]==pow3[z]);swap(v,r[i]);e[i]=z;updates++;jobs.emplace_back(i,++ver[i]);
                    vector<U> w(c);bool nonzero=false;U scale=M/pow3[z];if(z){for(int j=i+1;j<c;j++){w[j]=mod(uint64_t(r[i][j])*scale);nonzero|=w[j]!=0;}if(nonzero)pending.push_back(move(w));}}
                assert(v[i]%pow3[e[i]]==0);U a=v[i]/pow3[e[i]];sub(v,r[i],a,i);}}
    void close(){insert(vector<U>(c,1));while(!jobs.empty()||!pending.empty()){while(!pending.empty()){auto v=move(pending.front());pending.pop_front();insert(move(v));}if(jobs.empty())continue;auto [i,v]=jobs.front();jobs.pop_front();if(v!=ver[i])continue;auto b=r[i];for(const auto& y:Y){vector<U> w(c);for(int j=i+1;j<c;j++)w[j]=mulsmall(b[j],y[j]-y[i]);insert(move(w),i+1);}}}
    vector<F> coord(vector<U> v)const{vector<F> a((c+63)/64);for(int i=0;i<c;i++)if(v[i]){assert(v[i]%pow3[e[i]]==0);U q=v[i]/pow3[e[i]];if(q%3==1)a[i/64].u|=W(1)<<(i%64);if(q%3==2)a[i/64].v|=W(1)<<(i%64);sub(v,r[i],q,i);}return a;}
    Result graded(const Sector& s){Result out;out.w=s.w;out.c=c;out.K=K;out.updates=updates;vector<vector<vector<F>>> spaces;vector<vector<U>> prev{vector<U>(c,1)};R3 total(c);for(int d=0;d<=K;d++){R3 rank(c);vector<vector<F>> cur;vector<vector<U>> reps;
            if(d==0){auto v=coord(prev[0]);assert(rank.insert(v));cur.push_back(v);total.insert(v);reps=prev;}
            else for(const auto& b:prev)for(const auto& y:Y){vector<U> v(c);for(int j=0;j<c;j++)v[j]=mulsmall(b[j],y[j]);auto a=coord(v);if(rank.insert(a)){total.insert(a);cur.push_back(move(a));reps.push_back(move(v));}}
            out.h.push_back(rank.rank);spaces.push_back(move(cur));prev.swap(reps);if(prev.empty())break;
        }out.rank=total.rank;assert(total.rank==c);int sum=accumulate(out.h.begin(),out.h.end(),0);out.mix=sum-c;out.quot=out.h;
        if(out.mix){for(int d=0;d<(int)spaces.size();d++){R3 rest(c);for(int j=0;j<(int)spaces.size();j++)if(j!=d)for(const auto& a:spaces[j])rest.insert(a);out.quot[d]=c-rest.rank;}}
        for(int d=0;d<(int)out.quot.size();d++)out.upper+=min(out.quot[d],s.H[d]);assert(out.upper<=c);return out;}
};
int main(int argc,char**argv){assert(argc>=2);ifstream f(argv[1]);int N;f>>N;vector<Sector> s(N);for(auto& a:s){f>>a.n>>a.c>>a.K>>a.w;a.H.resize(a.K+1);for(int& x:a.H)f>>x;a.p.assign(a.c,vector<int>(a.n));for(auto& v:a.p)for(int& x:v)f>>x;}assert(f);int limit=argc>=3?atoi(argv[2]):N;limit=min(limit,N);vector<Result> r(limit);int done=0,def=0;double start=omp_get_wtime();
    #pragma omp parallel for schedule(dynamic,1)
    for(int i=0;i<limit;i++){Order o(s[i]);o.close();r[i]=o.graded(s[i]);
        #pragma omp critical
        {done++;def+=r[i].c-r[i].upper;if(r[i].upper<r[i].c){cout<<"BAD "<<r[i].w<<" size="<<r[i].c<<" upper="<<r[i].upper<<" mix="<<r[i].mix<<" h=";for(auto a:r[i].h)cout<<a<<",";cout<<" quotient=";for(auto a:r[i].quot)cout<<a<<",";cout<<endl;}if(done%50==0||done==limit)cerr<<done<<"/"<<limit<<" defect="<<def<<" seconds="<<omp_get_wtime()-start<<endl;}}
    uint64_t rank=0,upper=0,updates=0,mix=0;map<vector<int>,int> hist;for(auto& a:r){rank+=a.c;upper+=a.upper;updates+=a.updates;mix+=a.mix;hist[a.h]++;}cout<<"DONE sectors="<<limit<<" order_rank="<<rank<<" graded_upper="<<upper<<" mixed_overlap="<<mix<<" lattice_updates="<<updates<<" profiles="<<hist.size()<<endl;
}
