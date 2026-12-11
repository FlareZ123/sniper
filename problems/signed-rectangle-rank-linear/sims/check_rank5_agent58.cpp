// Exact proof replay for S(5) <= 7. Standard C++17, no external libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int R=5, N=(1<<R)-1, T=7, SPACE=1<<(4*R);
using Mask=uint32_t;
using Mat=vector<vector<int>>;
Mat minor_matrix(const Mat& a,int i,int j){
    int n=a.size(); Mat b(n-1,vector<int>(n-1));
    for(int x=0,u=0;x<n;x++) if(x!=i){
        for(int y=0,v=0;y<n;y++) if(y!=j)b[u][v++]=a[x][y];
        u++;
    }
    return b;
}
int det(const Mat& a){
    if(a.empty())return 1;
    int d=0;
    for(int j=0;j<int(a.size());j++) if(a[0][j])
        d+=(j%2?-1:1)*a[0][j]*det(minor_matrix(a,0,j));
    return d;
}
int minimal_count(const vector<Mask>& a){
    int out=0;
    for(Mask x:a){bool minimal=true;for(Mask y:a)
        if(x!=y&&(x&y)==y){minimal=false;break;}
        out+=minimal;
    }
    return out;
}
vector<array<Mask,N>> perm;
unordered_map<Mask,Mask> canon_cache;
Mask permute(Mask a,const array<Mask,N>&p){
    Mask b=0;for(;a;a&=a-1)b|=p[__builtin_ctz(a)];return b;
}
Mask canonical(Mask a){
    auto it=canon_cache.find(a);if(it!=canon_cache.end())return it->second;
    Mask best=a;for(auto&p:perm)best=min(best,permute(a,p));
    return canon_cache[a]=best;
}
int code[N+1],chosen[T],sums[1<<T];
uint32_t stamp=0,seen[SPACE];uint64_t dictionary_tests=0;
vector<int> targets;
bool dictionary_test(){
    ++stamp;++dictionary_tests;assert(stamp!=0);
    sums[0]=0;seen[0]=stamp;int n=1;
    for(int i=0;i<T;i++){
        for(int j=0;j<n;j++){sums[n+j]=sums[j]+chosen[i];seen[sums[n+j]]=stamp;}
        n*=2;
    }
    for(int j=0;j<n;j++){
        bool ok=true;
        for(int x:targets)if(seen[sums[j]+x]!=stamp){ok=false;break;}
        if(ok)return true;
    }
    return false;
}
bool dictionary_dfs(int p,int start){
    if(p==T)return dictionary_test();
    for(int i=start;i<=int(targets.size())-(T-p);i++){
        chosen[p]=targets[i];if(dictionary_dfs(p+1,i+1))return true;
    }
    return false;
}
unordered_map<Mask,bool> dictionary_cache;
bool small_dictionary(Mask a){
    a=canonical(a);auto it=dictionary_cache.find(a);
    if(it!=dictionary_cache.end())return it->second;
    if(__builtin_popcount(a)<=T)return dictionary_cache[a]=true;
    targets.clear();for(int i=0;i<N;i++)if((a>>i)&1)targets.push_back(code[i+1]);
    sort(targets.rbegin(),targets.rend());
    return dictionary_cache[a]=dictionary_dfs(0,0);
}
unordered_set<Mask> basis_visited;
map<int,uint64_t> hist;
uint64_t canonical_invertible=0,closures=0,dictionary_cases=0,failures=0;
void check_basis(const array<int,R>& bs){
    Mask bm=0;for(int x:bs)bm|=Mask(1)<<(x-1);
    if(basis_visited.count(bm))return;
    for(auto&p:perm)basis_visited.insert(permute(bm,p));
    Mat b(R,vector<int>(R));
    for(int i=0;i<R;i++)for(int j=0;j<R;j++)b[i][j]=(bs[i]>>j)&1;
    int d=det(b);if(!d)return;++canonical_invertible;
    int adj[R][R];
    for(int i=0;i<R;i++)for(int j=0;j<R;j++)adj[i][j]=((i+j)%2?-1:1)*det(minor_matrix(b,j,i));
    array<Mask,N> good{},ones{};
    for(int y=1;y<=N;y++){
        int x[R]{};
        for(int i=0;i<R;i++)for(int j=0;j<R;j++)if((y>>j)&1)x[i]+=adj[i][j];
        for(int a=1;a<=N;a++){
            int z=0;for(int i=0;i<R;i++)if((a>>i)&1)z+=x[i];
            if(z==0||z==d)good[y-1]|=Mask(1)<<(a-1);
            if(z==d)ones[y-1]|=Mask(1)<<(a-1);
        }
        assert((good[y-1]&bm)==bm);
    }
    Mask all=(Mask(1)<<N)-1;
    unordered_set<Mask> family{all};vector<Mask> list{all};
    for(Mask g:good){size_t n=list.size();for(size_t i=0;i<n;i++){
        Mask a=list[i]&g;if(family.insert(a).second)list.push_back(a);
    }}
    for(Mask a:list){
        ++closures;Mask xset=0;vector<Mask> cs,rs;
        for(int y=0;y<N;y++)if((a&good[y])==a){cs.push_back(a&ones[y]);xset|=Mask(1)<<y;}
        for(int i=0;i<N;i++)if((a>>i)&1){Mask row=0;
            for(size_t j=0;j<cs.size();j++)if((cs[j]>>i)&1)row|=Mask(1)<<j;
            rs.push_back(row);
        }
        int bound=min(minimal_count(cs),minimal_count(rs));++hist[bound];assert(bound>=R);
        if(bound>T){
            ++dictionary_cases;
            Mask first=a,second=xset;
            if(__builtin_popcount(first)>__builtin_popcount(second))swap(first,second);
            if(!small_dictionary(first)&&!small_dictionary(second)){
                ++failures;cerr<<"FAILED "<<a<<" "<<xset<<"\n";
            }
        }
    }
}
void basis_dfs(array<int,R>&a,int k,int lo){
    if(k==R){check_basis(a);return;}
    for(int x=lo;x<=N-(R-k)+1;x++){a[k]=x;basis_dfs(a,k+1,x+1);}
}
int main(){
    array<int,R> p;iota(p.begin(),p.end(),0);
    do{array<Mask,N> a{};for(int x=1;x<=N;x++){
        int y=0;for(int k=0;k<R;k++)if((x>>k)&1)y|=1<<p[k];
        a[x-1]=Mask(1)<<(y-1);
    }perm.push_back(a);}while(next_permutation(p.begin(),p.end()));
    for(int x=1;x<=N;x++)for(int k=0;k<R;k++)if((x>>k)&1)code[x]|=1<<(4*k);
    array<int,R>a;basis_dfs(a,0,1);
    cout<<"canonical invertible pivots "<<canonical_invertible<<"; closures "<<closures<<"; visited bases "<<basis_visited.size()<<"\n";
    cout<<"positive bounds ";for(auto[k,v]:hist)cout<<k<<":"<<v<<",";cout<<"\n";
    cout<<"dictionary cases "<<dictionary_cases<<"; distinct cached sets "<<dictionary_cache.size()<<"; dictionary tests "<<dictionary_tests<<"; failures "<<failures<<"\n";
    assert(canonical_invertible==1153&&closures==3556496&&basis_visited.size()==169911);
    assert((hist==map<int,uint64_t>{{5,310914},{6,1600738},{7,1206156},{8,399300},{9,33470},{10,5918}}));
    assert(dictionary_cases==438688&&failures==0);
    cout<<"PASS\n";
}
