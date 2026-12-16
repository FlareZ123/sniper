// Exact unlabeled connected-host join profiles, with full-support repair.
// g++ -O3 -std=c++17 -fopenmp partition-support-profiles.cpp -o profiles
// OMP_NUM_THREADS=4 ./profiles 9 8 8 unrestricted.txt
// OMP_NUM_THREADS=4 ./profiles 10 9 6 cap6.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
#include <omp.h>
using namespace std;
using Mask=uint64_t;
using U64=uint64_t;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
bool edge(Mask m,int i,int j){return i!=j && ((m>>bit(i,j))&1);}
using Adj=array<uint16_t,10>;
Adj adj(Mask m,int n){Adj a{};for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(edge(m,i,j)){a[i]|=1<<j;a[j]|=1<<i;}return a;}
Mask canonical(Mask m,int n){
    Adj a=adj(m,n);array<int,10> col{},p{};for(int i=0;i<n;++i){col[i]=__builtin_popcount(a[i]);p[i]=i;}
    for(int it=0;it<n;++it){
        array<uint64_t,10> sig{};for(int i=0;i<n;++i){uint64_t s=uint64_t(col[i])<<40;uint16_t w=a[i];while(w){int j=__builtin_ctz(w);w&=w-1;s+=uint64_t(1)<<(4*col[j]);}sig[i]=s;}
        sort(p.begin(),p.begin()+n,[&](int i,int j){return sig[i]<sig[j];});
        array<int,10> next{};int k=0;for(int j=0;j<n;++j){if(j&&sig[p[j]]!=sig[p[j-1]])++k;next[p[j]]=k;}
        if(next==col)break;col=next;
    }
    sort(p.begin(),p.begin()+n,[&](int i,int j){return col[i]!=col[j]?col[i]<col[j]:i<j;});
    array<pair<int,int>,10> blocks{};int k=0;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&col[p[j]]==col[p[i]];++j);blocks[k++]={i,j};}
    Mask best=~Mask(0);
    auto rec=[&](auto&& self,int h)->void{
        if(h==k){Mask q=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(a[p[j]]&(1<<p[i]))q|=Mask(1)<<bit(i,j);best=min(best,q);return;}
        auto [i,j]=blocks[h];do{self(self,h+1);}while(next_permutation(p.begin()+i,p.begin()+j));
    };rec(rec,0);return best;
}
vector<Mask> extend(const vector<Mask>& prev,int n){
    int N=1<<(n-1);vector<Mask> tmp(prev.size()*N);
    #pragma omp parallel for schedule(dynamic,64)
    for(size_t i=0;i<prev.size();++i)for(int a=0;a<N;++a)tmp[i*N+a]=canonical(prev[i]|(Mask(a)<<bit(0,n-1)),n);
    sort(tmp.begin(),tmp.end());tmp.erase(unique(tmp.begin(),tmp.end()),tmp.end());tmp.shrink_to_fit();return tmp;
}
bool connected(const Adj& a,const Adj& b,int n){unsigned seen=1,work=1;while(work){int i=__builtin_ctz(work);work&=work-1;unsigned fresh=(a[i]|b[i])&~seen;seen|=fresh;work|=fresh;}return seen==((1u<<n)-1);}
bool connected(Mask m,int n){return connected(adj(m,n),Adj{},n);}
vector<vector<Mask>> partitions(int n){
    vector<vector<Mask>> P(n);vector<int> b(n);
    auto rec=[&](auto&& self,int i,int k,Mask m)->void{if(i==n){P[n-k].push_back(m);return;}for(int c=0;c<=k;++c){Mask q=m;for(int j=0;j<i;++j)if(b[j]==c)q|=Mask(1)<<bit(j,i);b[i]=c;self(self,i+1,k+(c==k),q);}};
    rec(rec,0,0,0);return P;
}
struct Pairs{int a,b,words;vector<vector<U64>> rows;};
int main(int argc,char**argv){
    int maxn=argc>1?atoi(argv[1]):9;int limit=argc>2?atoi(argv[2]):8;int cap=argc>3?atoi(argv[3]):8;
    assert(maxn>=2 && maxn<=10 && cap>=0 && cap<=9 && limit>=1 && limit<=18);
    vector<Mask> hosts={0};ofstream out(argc>4?argv[4]:"profiles.txt");assert(out);
    U64 host_counts[]={0,1,2,4,11,34,156,1044,12346,274668,12005168};
    for(int n=2;n<=maxn;++n){
        hosts=extend(hosts,n);cerr<<"hosts "<<n<<" "<<hosts.size()<<endl;
        assert(hosts.size()==host_counts[n]);
        auto P=partitions(n);vector<vector<Adj>> PA(n);for(int i=0;i<n;++i)for(auto p:P[i])PA[i].push_back(adj(p,n));
        vector<vector<unsigned>> support(n);
        for(int r=0;r<n;++r)for(auto &a:PA[r]){unsigned t=0;for(int i=0;i<n;++i)if(a[i])t|=1u<<i;support[r].push_back(t);}
        vector<Pairs> pairs;
        for(int a=0;a<n&&a<=cap;++a)for(int b=a;b<n&&b<=cap;++b){if(a+b<n-1||a+b>limit)continue;Pairs t{a,b,int((P[b].size()+63)/64),{}};t.rows.resize(P[a].size(),vector<U64>(t.words));
            #pragma omp parallel for schedule(static)
            for(size_t i=0;i<P[a].size();++i)for(size_t j=0;j<P[b].size();++j)if(connected(PA[a][i],PA[b][j],n))t.rows[i][j/64]|=U64(1)<<(j%64);
            pairs.push_back(move(t));}
        vector<set<vector<U64>>> threadprof(omp_get_max_threads());
        #pragma omp parallel for schedule(dynamic,64)
        for(size_t gidx=0;gidx<hosts.size();++gidx){
            auto g=hosts[gidx];if(!connected(g,n))continue;
            bool skip=false;for(int r=cap+1;r<n&&!skip;++r)for(auto p:P[r])if((p&g)==p){skip=true;break;}if(skip)continue;
            vector<vector<int>> idx(n);vector<vector<U64>> bits(n);int maxr=0;
            for(int r=0;r<n&&r<=cap;++r){bits[r].resize((P[r].size()+63)/64);for(size_t i=0;i<P[r].size();++i)if((P[r][i]&g)==P[r][i]){idx[r].push_back(i);bits[r][i/64]|=U64(1)<<(i%64);maxr=r;}}
            vector<U64> q{U64(maxr)};
            for(const auto& t:pairs){U64 count=0;if(idx[t.b].size()<size_t(t.words)){for(int i:idx[t.a])for(int j:idx[t.b])count+=(t.rows[i][j/64]>>(j%64))&1;}else{for(int i:idx[t.a])for(int j=0;j<t.words;++j)count+=__builtin_popcountll(t.rows[i][j]&bits[t.b][j]);}q.push_back(count);}
            auto coeff=[&](int a,int b)->U64{for(size_t h=0;h<pairs.size();++h)if(pairs[h].a==a&&pairs[h].b==b)return q[h+1];return 0;};
            auto sup=[&](int a,int b)->U64{U64 count=0;for(int i:idx[a])for(int j:idx[b])if((support[a][i]|support[b][j])==((1u<<n)-1))++count;return count;};
            if(n==9&&limit>=8&&cap>=6){
                U64 x=coeff(3,5),y=coeff(4,4),z=coeff(2,6);
                bool u=4*y<5*x, v=cap==6&&6*y<3*x+24*z;
                if(u||v){
                    U64 X=sup(3,5),Y=sup(4,4),Z=sup(2,6);
                    if(u)assert(4*Y>=5*X);
                    if(v)assert(6*Y>=3*X+24*Z);
                    #pragma omp critical
                    cerr<<"SUPPORT9 "<<g<<" "<<maxr<<" "<<x<<" "<<y<<" "<<z<<" "<<X<<" "<<Y<<" "<<Z<<" "<<u<<" "<<v<<endl;
                }
            }
            if(n==10&&cap==6&&limit>=9){
                U64 x=coeff(3,6),y=coeff(4,5);
                if(y<3*x){U64 X=sup(3,6),Y=sup(4,5);assert(Y>=3*X);
                    #pragma omp critical
                    cerr<<"SUPPORT10 "<<g<<" "<<maxr<<" "<<x<<" "<<y<<" "<<X<<" "<<Y<<endl;
                }
            }
            if(any_of(q.begin()+1,q.end(),[](U64 x){return x!=0;}))threadprof[omp_get_thread_num()].insert(move(q));
        }
        set<vector<U64>> prof;for(auto& x:threadprof)prof.insert(x.begin(),x.end());
        cerr<<"profiles "<<n<<" "<<prof.size()<<endl;
        out<<n<<' '<<prof.size()<<' '<<pairs.size()<<'\n';for(const auto&t:pairs)out<<t.a<<' '<<t.b<<' ';out<<'\n';for(const auto&q:prof){for(auto x:q)out<<x<<' ';out<<'\n';}out.flush();assert(out);
    }
}