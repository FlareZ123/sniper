#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
int pop(Mask x){return __builtin_popcountll(x);}
int first(Mask x){assert(x);return __builtin_ctzll(x);}
int points(const char*s){int x=0;for(;*s;s++)x|=1<<(*s-'0');return x;}
bool adjacent(int a,int b){return pop(a&b)==3;}
struct Option{Mask inside,closed;int size;};
vector<int> V,R;
vector<Mask> adj;
vector<vector<Option>> through;
unordered_map<Mask,int> memo;
int solve(Mask S){
    if(!S)return 0;
    auto it=memo.find(S);if(it!=memo.end())return it->second;
    Mask C=S&-S,old=0;
    while(C!=old){old=C;for(Mask x=C;x;x&=x-1)C|=adj[first(x)]&S;}
    if(C!=S)return memo[S]=solve(C)+solve(S^C);
    int v=-1,deg=-1;
    for(Mask x=S;x;x&=x-1){int i=first(x),d=pop(adj[i]&S);if(d>deg){v=i;deg=d;}}
    int best=solve(S^(Mask(1)<<v));
    for(const auto&o:through[v])if((o.inside&S)==o.inside)
        best=max(best,o.size+solve(S&~o.closed));
    return memo[S]=best;
}
void run(const vector<int>& A,int type,int expected){
    R.clear();for(int v:V){bool ok=true;for(int u:A)if(pop(v&u)>=3){ok=false;break;}if(ok)R.push_back(v);}
    int n=R.size();assert(n<64);adj.assign(n,0);through.assign(n,{});
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&adjacent(R[i],R[j]))adj[i]|=Mask(1)<<j;
    auto add=[&](const vector<int>& I){Mask m=0,c=0;for(int i:I){m|=Mask(1)<<i;c|=adj[i];}c|=m;Option o{m,c,int(I.size())};for(int i:I)through[i].push_back(o);};
    for(int i=0;i<n;i++)add({i});
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adjacent(R[i],R[j]))add({i,j});
    if(type>=2)for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
        int e=adjacent(R[i],R[j])+adjacent(R[i],R[k])+adjacent(R[j],R[k]);
        if(e==2||(e==3&&type>=3))add({i,j,k});
    }
    if(type>=4)for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
        int e=adjacent(R[i],R[j])+adjacent(R[i],R[k])+adjacent(R[i],R[l])+adjacent(R[j],R[k])+adjacent(R[j],R[l])+adjacent(R[k],R[l]);
        if(e==6)add({i,j,k,l});
    }
    memo.clear();int b=solve((Mask(1)<<n)-1);assert(b==expected);
    cout<<"anchor type "<<type<<": residual "<<n<<", exact optimum "<<b<<", total "<<b+A.size()<<", memo states "<<memo.size()<<"\n";
}
int main(){
    for(int i=0;i<256;i++)if(pop(i)==4)V.push_back(i);
    assert(V.size()==70);
    run({points("1234"),points("0234"),points("0134"),points("0124")},4,10);
    run({points("1234"),points("0234"),points("0134")},3,12);
    run({points("0123"),points("0124"),points("0135")},2,12);
    run({points("0123"),points("0124")},1,12);
    vector<vector<int>> witness={{points("0123"),points("0124"),points("0125"),points("0134")},
        {points("0356"),points("0357"),points("1357"),points("3567")},
        {points("2345"),points("2346"),points("2347"),points("2457")},
        {points("0167"),points("0267"),points("1267"),points("0467")},
        {points("1456")}};
    int total=0;
    for(size_t i=0;i<witness.size();i++){
        int e=0;auto&C=witness[i];total+=C.size();
        for(size_t a=0;a<C.size();a++)for(size_t b=a+1;b<C.size();b++)e+=adjacent(C[a],C[b]);
        assert(16*int(C.size())-2*e<=54);
        assert(C.size()==1||e==5);
        for(size_t j=0;j<i;j++)for(int u:C)for(int v:witness[j])assert(pop(u&v)<3);
    }
    assert(total==17);cout<<"17-vertex upper-bound witness checked\n";
}
