// GNU C++17: g++ -O3 -std=c++17 q8max144.cpp -o q8max144 && ./q8max144
// Exact finite checks for the Q8 threshold-7 extremum. No floating point or RNG.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
int wt(int x){return __builtin_popcount((unsigned)x);}
int pc(Mask m){return __builtin_popcountll((unsigned long long)m)+__builtin_popcountll((unsigned long long)(m>>64));}
int low(Mask m){assert(m);unsigned long long l=m;return l?__builtin_ctzll(l):64+__builtin_ctzll((unsigned long long)(m>>64));}
struct Block{Mask mask; bool pair;};
vector<Block> blocks;
long long nodes;
bool dfs(Mask free,int p,int s,int slack,const vector<int>& opts){
    ++nodes;assert(pc(free)==14*p+8*s+slack);
    if(!p&&!s)return true;
    vector<int> av;array<int,128> cov{};int np=0,ns=0;Mask covered=0;
    for(int j:opts){const auto& b=blocks[j];if((b.pair?!p:!s)||(b.mask&free)!=b.mask)continue;
        av.push_back(j);np+=b.pair;ns+=!b.pair;covered|=b.mask;
        for(Mask v=b.mask;v;v&=v-1)++cov[low(v)];}
    if(np<p||ns<s)return false;
    int n=pc(free&~covered);if(n>slack)return false;free&=covered;slack-=n;
    int ix=-1,best=99999;for(Mask v=free;v;v&=v-1){int i=low(v);if(cov[i]<best){best=cov[i];ix=i;if(best==1)break;}}
    assert(ix>=0);Mask bit=(Mask)1<<ix;
    for(int j:av){const auto& b=blocks[j];if((b.mask&bit)&&dfs(free^b.mask,p-b.pair,s-!b.pair,slack,av))return true;}
    return slack&&dfs(free^bit,p,s,slack-1,av);
}
void run(const char* label,Mask free,int remaining){
    vector<int> av;for(int j=0;j<(int)blocks.size();++j)if((blocks[j].mask&free)==blocks[j].mask)av.push_back(j);
    for(int p=0;2*p<=remaining;++p){int s=remaining-2*p,slack=pc(free)-14*p-8*s;if(slack<0)continue;
        nodes=0;bool yes=dfs(free,p,s,slack,av);
        cout<<label<<" p="<<p<<" s="<<s<<" slack="<<slack<<" nodes="<<nodes<<" exists="<<yes<<'\n';assert(!yes);}
}
void make_blocks(const vector<int>& centers,const array<Mask,256>& balls){
    blocks.clear();for(int x:centers)for(int y:centers)if(x<y&&wt(x^y)==2){assert(pc(balls[x]|balls[y])==14);blocks.push_back({balls[x]|balls[y],true});}
    for(int x:centers){assert(pc(balls[x])==8);blocks.push_back({balls[x],false});}
}
int main(){
    // Harper's initial segments in Q7 (weight, then lexicographic subsets).
    vector<int> order;for(int x=0;x<128;++x)order.push_back(x);
    sort(order.begin(),order.end(),[](int a,int b){return wt(a)==wt(b)?a>b:wt(a)<wt(b);});
    Mask N=0;int min_boundary=128;for(int m=1;m<=55;++m){int x=order[m-1];N|=(Mask)1<<x;for(int i=0;i<7;++i)N|=(Mask)1<<(x^(1<<i));if(m>=10)min_boundary=min(min_boundary,pc(N)-m);}
    cout<<"Harper m=10..55 min="<<min_boundary<<'\n';assert(min_boundary==28);
    for(int m=2;m<=9;++m){int h=8-9/m;assert(h*(h-1)/2-(m-1)>h);}
    vector<int>E,O;for(int x=0;x<256;++x)(wt(x)%2?O:E).push_back(x);
    array<Mask,256>B{};for(int x:E)for(int j=0;j<128;++j)if(wt(x^O[j])==1)B[x]|=(Mask)1<<j;
    make_blocks(E,B);assert(blocks.size()==1920);
    run("one-parity",~(B[0]|B[3]),15); // total 17 centers, one pair fixed
    // Explicit 16-center witness: each center has exactly one distance-two partner.
    vector<int> witness={0,3,175,255,114,178,209,225,77,108,53,57,198,202,30,156};
    for(int x:witness){assert(wt(x)%2==0);int degree=0;for(int y:witness)if(x!=y&&wt(x^y)==2)++degree;assert(degree==1);}
    assert(witness.size()==16);sort(witness.begin(),witness.end());assert(adjacent_find(witness.begin(),witness.end())==witness.end());
    cout<<"144 witness PASS\n";
    // Translate the unique low hole to 0; center vertices have odd parity.
    assert(E[0]==0);B={};for(int x:O)for(int j=1;j<128;++j)if(wt(x^E[j])==1)B[x]|=(Mask)1<<j;
    vector<int> regular;for(int x:O)if(wt(x)>1)regular.push_back(x);make_blocks(regular,B);
    for(const auto& special:vector<vector<int>>{{1,2},{1,2,13},{1,2,4}}){
        Mask used=1;for(int x:special)used|=B[x];int count=pc(used)-1;
        if(special.size()==2){assert(count==13);run("hole-2-tree",~used,16);}
        else if(special[2]==13){assert(count==19);run("hole-2-attached",~used,15);}
        else{assert(count==18);run("hole-3-cycle",~used,15);}
    }
    cout<<"All exact checks PASS\n";
}
