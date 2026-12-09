// Exact host census and connected partition-pair profiles, orders <=8.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using U64=uint64_t;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
bool edge(Mask m,int i,int j){return i!=j && ((m>>bit(i,j))&1);}
Mask canonical(Mask m,int n){
    vector<int> deg(n),p(n);for(int i=0;i<n;++i){p[i]=i;for(int j=0;j<n;++j)deg[i]+=edge(m,i,j);}
    sort(p.begin(),p.end(),[&](int i,int j){return deg[i]!=deg[j]?deg[i]<deg[j]:i<j;});
    vector<pair<int,int>> blocks;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&deg[p[j]]==deg[p[i]];++j);blocks.emplace_back(i,j);}
    Mask best=~Mask(0);
    auto rec=[&](auto&& self,int k)->void{
        if(k==(int)blocks.size()){
            Mask q=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(edge(m,p[i],p[j]))q|=Mask(1)<<bit(i,j);
            best=min(best,q);return;
        }
        auto [i,j]=blocks[k];do{self(self,k+1);}while(next_permutation(p.begin()+i,p.begin()+j));
    };
    rec(rec,0);return best;
}
vector<Mask> extend(const vector<Mask>& prev,int n,bool canon){
    vector<Mask> out;unordered_set<Mask> seen;
    for(auto m:prev)for(int a=0;a<(1<<(n-1));++a){Mask q=m|(Mask(a)<<bit(0,n-1));if(canon)q=canonical(q,n);if(seen.insert(q).second)out.push_back(q);}
    sort(out.begin(),out.end());return out;
}
bool connected(Mask m,int n){int seen=1;for(;;){int old=seen;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(edge(m,i,j)&&(seen&((1<<i)|(1<<j))))seen|=(1<<i)|(1<<j);if(old==seen)return seen==(1<<n)-1;}}
vector<vector<Mask>> partitions(int n){
    vector<vector<Mask>> P(n);vector<int> b(n);
    auto rec=[&](auto&& self,int i,int k,Mask m)->void{if(i==n){P[n-k].push_back(m);return;}for(int c=0;c<=k;++c){Mask q=m;for(int j=0;j<i;++j)if(b[j]==c)q|=Mask(1)<<bit(j,i);b[i]=c;self(self,i+1,k+(c==k),q);}};
    rec(rec,0,0,0);return P;
}
struct Pairs{int a,b,words;vector<vector<U64>> rows;};
int main(){
    vector<Mask> hosts={0};const int limit=7, cap=5;
    const size_t host_counts[]={0,1,2,4,11,34,156,1044,133632};
    const size_t profile_counts[]={0,0,1,2,5,17,79,569,5660};
    for(int n=2;n<=8;++n){
        hosts=extend(hosts,n,n<=7);cerr<<"hosts "<<n<<" "<<hosts.size()<<endl;assert(hosts.size()==host_counts[n]);
        auto P=partitions(n);vector<Pairs> pairs;
        for(int a=0;a<n&&a<=cap;++a)for(int b=a;b<n&&b<=cap;++b){if(a+b<n-1||a+b>limit)continue;Pairs t{a,b,int((P[b].size()+63)/64),{}};for(auto u:P[a]){vector<U64> row(t.words);for(size_t j=0;j<P[b].size();++j)if(connected(u|P[b][j],n))row[j/64]|=U64(1)<<(j%64);t.rows.push_back(move(row));}pairs.push_back(move(t));}
        set<vector<U64>> prof;
        for(auto g:hosts){
            if(!connected(g,n))continue;
            vector<vector<int>> idx(n);vector<vector<U64>> bits(n);int maxr=0;
            for(int r=0;r<n;++r){bits[r].resize((P[r].size()+63)/64);for(size_t i=0;i<P[r].size();++i)if((P[r][i]&g)==P[r][i]){idx[r].push_back(i);bits[r][i/64]|=U64(1)<<(i%64);maxr=r;}}
            if(maxr>cap)continue;
            vector<U64> q{U64(maxr)};
            for(const auto& t:pairs){U64 count=0;for(int i:idx[t.a])for(int j=0;j<t.words;++j)count+=__builtin_popcountll(t.rows[i][j]&bits[t.b][j]);q.push_back(count);}
            if(any_of(q.begin()+1,q.end(),[](U64 x){return x!=0;}))prof.insert(move(q));
        }
        cerr<<"profiles "<<n<<" "<<prof.size()<<endl;assert(prof.size()==profile_counts[n]);
        cout<<n<<' '<<prof.size()<<' '<<pairs.size()<<'\n';for(const auto&t:pairs)cout<<t.a<<' '<<t.b<<' ';cout<<'\n';for(const auto&q:prof){for(auto x:q)cout<<x<<' ';cout<<'\n';}
    }
}
