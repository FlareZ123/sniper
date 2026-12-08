// Exact lower-bound certificates for GZ_n over F_p.
// A full projected rank I_n proves equality by the characteristic-zero upper bound.
// g++ -O3 -march=native -std=c++20 gt_rank.cpp -o gt_rank
// ./gt_rank 9 2 ; ./gt_rank 9 3 ; ./gt_rank 9 5 ; ./gt_rank 9 7
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Vec=vector<uint8_t>;
int fact[12];
int rankperm(const array<int,12>& a,int n){
    unsigned seen=0;int r=0;
    for(int i=0;i<n;i++){
        unsigned b=1u<<a[i];
        r+=(a[i]-__builtin_popcount(seen&(b-1)))*fact[n-i-1];seen|=b;
    }return r;
}
struct Level{
    int n,N;vector<int> dest,emb;
    Level(int n):n(n),N(fact[n]),dest(size_t(N)*(n-1)),emb(fact[n-1]){
        array<int,12>a{};iota(a.begin(),a.end(),0);int p=0;
        do{
            if(a[n-1]==n-1)emb[rankperm(a,n-1)]=p;
            for(int i=0;i<n-1;i++){
                swap(a[i],a[n-1]);dest[size_t(p)*(n-1)+i]=rankperm(a,n);
                swap(a[i],a[n-1]);
            }p++;
        }while(next_permutation(a.begin(),a.begin()+n));
        assert(p==N);
    }
    Vec embed(const Vec&v)const{
        Vec w(N);assert(v.size()==emb.size());
        for(int p=0;p<(int)v.size();p++)w[emb[p]]=v[p];return w;
    }
    template<int P>Vec mult(const Vec&v)const{
        // Each output has exactly n-1 predecessors. No uint8 overflow for n<=11,p<=11.
        static_assert(P<=11);assert((n-1)*(P-1)<=255);
        Vec w(N);for(int p=0;p<N;p++)if(v[p]){
            const int*d=&dest[size_t(p)*(n-1)];
            for(int i=0;i<n-1;i++)w[d[i]]+=v[p];
        }for(auto& x:w)x%=P;return w;
    }
};
template<int P>struct Rank{
    vector<Vec> rows;int cnt=0,n;
    Rank(int n):rows(n),n(n){}
    bool insert(Vec v){
        for(int h=n-1;h>=0;h--){int x=v[h];if(!x)continue;Vec&u=rows[h];
            if(u.empty()){
                int inv=1;while(inv*x%P!=1)inv++;
                v.resize(h+1);if(inv!=1)for(auto&a:v)a=(inv*a)%P;
                u=move(v);cnt++;return true;
            }
            int mul=P-x;for(int i=0;i<=h;i++)v[i]=(v[i]+mul*u[i])%P;
        }return false;
    }
};
struct Basis{vector<vector<int>> exps;vector<int> piv;};
template<int P>Basis step(const vector<Level>& levels,const Basis& prev,int target){
    const Level&lev=levels.back();int n=lev.n;
    vector<int> coords;
    for(int p:prev.piv){int q=lev.emb[p];coords.push_back(q);
        for(int i=0;i<n-1;i++)coords.push_back(lev.dest[size_t(q)*(n-1)+i]);}
    sort(coords.begin(),coords.end());coords.erase(unique(coords.begin(),coords.end()),coords.end());
    vector<int> old(n-2,-1),firstdep(prev.exps.size(),2*(n-1));
    vector<Vec> prefix(n-1);prefix[0]={1};
    Rank<P> R(coords.size());Basis out;int tries=0;
    for(int pass=0;pass<2;pass++){
        fill(old.begin(),old.end(),-1);
        for(int i=0;i<(int)prev.exps.size();i++){
            const auto&e=prev.exps[i];int k=0;
            while(k<n-2&&e[k]==old[k])k++;
            for(;k<n-2;k++){
                Vec w=levels[k].embed(prefix[k]);
                for(int j=0;j<e[k];j++)w=levels[k].mult<P>(w);
                prefix[k+1]=move(w);
            }old=e;Vec v=lev.embed(prefix[n-2]);
            int start=pass?firstdep[i]+1:0;
            for(int j=0;j<start&&j<=2*(n-1);j++)v=lev.mult<P>(v);
            for(int j=start;j<=2*(n-1);j++){
                Vec w(coords.size());for(int z=0;z<(int)coords.size();z++)w[z]=v[coords[z]];
                tries++;if(R.insert(move(w))){
                    auto f=e;f.push_back(j);out.exps.push_back(move(f));
                    if(R.cnt==target){
                        for(int z=0;z<(int)coords.size();z++)if(!R.rows[z].empty())out.piv.push_back(coords[z]);
                        sort(out.exps.begin(),out.exps.end());
                        cout<<"p="<<P<<" n="<<n<<" rank="<<R.cnt<<" target="<<target<<" cols="<<coords.size()<<" tries="<<tries<<" FULL"<<endl;
                        return out;
                    }
                }else if(!pass){firstdep[i]=j;break;}
                v=lev.mult<P>(v);
            }
            if(n>=10&&i%100==99)cerr<<"p="<<P<<" n="<<n<<" pass="<<pass<<" parents="<<i+1<<" rank="<<R.cnt<<endl;
        }
    }
    cout<<"p="<<P<<" n="<<n<<" projected lower bound="<<R.cnt<<" target="<<target<<" INCOMPLETE (not a disproof)"<<endl;
    exit(2);
}
template<int P>void run(int maxn){
    int I[12]={1,1};for(int i=2;i<=maxn;i++)I[i]=I[i-1]+(i-1)*I[i-2];
    vector<Level> levels;Basis b{{{}},{0}};
    for(int n=2;n<=maxn;n++){levels.emplace_back(n);b=step<P>(levels,b,I[n]);}
}
int main(int argc,char**argv){
    if(argc!=3)return 1;int maxn=atoi(argv[1]),p=atoi(argv[2]);
    if(maxn<1||maxn>11)return 1;fact[0]=1;for(int i=1;i<12;i++)fact[i]=i*fact[i-1];
    switch(p){case 2:run<2>(maxn);break;case 3:run<3>(maxn);break;case 5:run<5>(maxn);break;case 7:run<7>(maxn);break;case 11:run<11>(maxn);break;default:return 1;}
}
