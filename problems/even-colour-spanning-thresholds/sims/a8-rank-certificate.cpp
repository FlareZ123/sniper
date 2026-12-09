// Exact graphic-matroid certificate for K8 with eight colours.
// Compile: c++ -O3 -std=c++17 a8-rank-certificate.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std; using U=uint32_t; const int n=8,m=28; const U ALL=(1u<<m)-1;
vector<pair<int,int>> E; int idx[n][n]; vector<unsigned char> cache(1u<<m,255);
vector<U> cls; vector<U> path; long long nodes=0; int cap;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
int rankcalc(U s){
    int p[n];iota(p,p+n,0);
    auto root=[&](int a){while(a!=p[a])a=p[a];return a;};
    int r=0;
    while(s){int i=ct(s);s&=s-1;auto[a,b]=E[i];a=root(a);b=root(b);if(a!=b){p[a]=b;r++;}}
    return r;
}
int rankof(U s){auto &v=cache[s];if(v==255)v=rankcalc(s);return v;}
// Every admissible nonempty colour class, using rank monotonicity.
void generate(U s,int start){
    if(s)cls.push_back(s);
    for(int i=start;i<m;i++){U b=s|(1u<<i);if(rankof(b)<=n-4)generate(b,i+1);}
}
// Invariant: candidates are disjoint from all chosen classes, with
// every union of 2 or 3 involving the candidate satisfying the rank bound.
bool dfs(U rem, vector<U> const&cand){
    nodes++;int slots=8-(int)path.size(), count=pc(rem);
    if(!rem)return slots==0;
    if(slots<=0||count<slots||count>slots*cap)return false;
    if(slots==1){
        if(find(cand.begin(),cand.end(),rem)!=cand.end()){path.push_back(rem);return true;}
        return false;
    }
    int minsize=max(1,count-(slots-1)*cap), maxsize=min(cap,count-slots+1);
    int counts[m]={}, mx=0;
    for(U b:cand){int z=pc(b);if(z<minsize||z>maxsize)continue;mx=max(mx,z);for(U q=b;q;q&=q-1)counts[ct(q)]++;}
    if(mx*slots<count)return false;
    int e=-1,best=INT_MAX;
    for(U q=rem;q;q&=q-1){int i=ct(q);if(counts[i]<best){best=counts[i];e=i;}}
    if(!best)return false;
    for(U b:cand){
        int z=pc(b);if(!(b&(1u<<e))||z<minsize||z>maxsize)continue;
        vector<U> next;U nr=rem^b;int nmax=min(cap,pc(nr)-(slots-2));
        for(U a:cand){
            if(a&b||pc(a)>nmax||rankof(a|b)>n-3)continue;
            bool ok=1;
            for(U x:path)if(rankof(a|b|x)>n-2){ok=0;break;}
            if(ok)next.push_back(a);
        }
        path.push_back(b);if(dfs(nr,next))return true;path.pop_back();
    }
    return false;
}
int main(){
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){idx[i][j]=idx[j][i]=E.size();E.push_back({i,j});}
    generate(0,0);cerr<<"classes="<<cls.size()<<"\n";
    sort(cls.begin(),cls.end(),[](U a,U b){return pc(a)>pc(b);});
    unordered_set<U> seen;
    // A largest class has at least ceil(28/8)=4 edges. One representative
    // of each orbit under the full symmetric group suffices.
    for(U x:cls){
        if(pc(x)<4)break;if(seen.count(x))continue;
        vector<int> p(n);iota(p.begin(),p.end(),0);
        do{U y=0;for(U q=x;q;q&=q-1){auto[a,b]=E[ct(q)];y|=1u<<idx[p[a]][p[b]];}seen.insert(y);}while(next_permutation(p.begin(),p.end()));
        cap=pc(x);vector<U> cand;
        for(U a:cls)if(!(a&x)&&pc(a)<=cap&&rankof(a|x)<=n-3)cand.push_back(a);
        path={x};auto old=nodes;bool ans=dfs(ALL^x,cand);
        cerr<<"first="<<x<<" cap="<<cap<<" rank="<<rankof(x)<<" nodes="<<nodes-old<<" total="<<nodes<<" ans="<<ans<<"\n";
        if(ans){for(U a:path){cout<<"class:";for(U q=a;q;q&=q-1){auto[i,j]=E[ct(q)];cout<<" "<<i<<j;}cout<<"\n";}return 0;}
    }
    cout<<"NO\n";
}
