// Independent exact local certificate for decorated C6 in K5 powers.
// g++ -O3 -std=c++17 plane_detour_agent7.cpp -o check && ./check
// All integer arithmetic; no SAT solver, randomized choices or external data.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr Mask FULL=(1u<<25)-1;
array<Mask,25> adj{};
array<int,6> path{};
array<Mask,6> wits{};
vector<unsigned char> contains(1u<<25);
uint64_t cycles=0,assignments=0,sets12=0;
int pop(Mask x){return __builtin_popcount(x);}
int take(Mask& x){int i=__builtin_ctz(x);x&=x-1;return i;}
void choose_witnesses(int j,Mask used){
    if(j==6){++assignments;if(!contains[used]){contains[used]=1;++sets12;}return;}
    Mask choices=wits[j]&~used;
    while(choices){int v=take(choices);choose_witnesses(j+1,used|(1u<<v));}
}
void cycle(int j,int start,Mask used){
    if(j==6){
        if(path[1]>path[5]||!(adj[path[5]]&(1u<<start)))return;
        ++cycles;
        for(int i=0;i<6;i++)wits[i]=adj[path[i]]&adj[path[(i+1)%6]];
        choose_witnesses(0,used);return;
    }
    Mask choices=adj[path[j-1]]&~used&~((1u<<(start+1))-1);
    while(choices){int v=take(choices);path[j]=v;cycle(j+1,start,used|(1u<<v));}
}
int main(){
    for(int x=0;x<25;x++)for(int y=0;y<25;y++)
        if(x!=y&&(x/5==y/5||x%5==y%5))adj[x]|=1u<<y;
    for(int x=0;x<25;x++){path[0]=x;cycle(1,x,1u<<x);}
    // Monotone subset closure: a set contains D iff some marked 12-set is its subset.
    for(Mask bit=1;bit<1u<<25;bit<<=1)
        for(Mask base=0;base<=FULL;base+=2*bit)
            for(Mask i=0;i<bit;i++)contains[base+bit+i]|=contains[base+i];
    uint64_t checked=0,dfree=0;int min9=1000000,max11=-1000000,maxsqfree=0,maxActive=-1000000;
    set<array<int,9>> types;
    for(Mask coloring=0;coloring<1u<<24;coloring++){
        ++checked; // choose one representative of complementary colorings
        if(contains[coloring]||contains[FULL^coloring])continue;
        ++dfree;
        array<int,5> rows{},cols{};array<int,10> size{},major{};
        for(int i=0;i<5;i++)for(int j=0;j<5;j++){
            int z=(coloring>>(5*i+j))&1;
            rows[i]|=z<<j;cols[j]|=z<<i;
        }
        array<int,6> h{},a{};
        for(int i=0;i<10;i++){
            int d=pop(i<5?rows[i]:cols[i-5]);major[i]=(d>=3);
            size[i]=max(d,5-d);++h[size[i]];
        }
        int m=0,s=0;
        for(int i=0;i<5;i++)for(int j=0;j<5;j++){
            int z=(rows[i]>>j)&1;m+=(major[i]==z&&major[5+j]==z);
        }
        // Each line has up to ten possible edge labels; charge each only once.
        array<Mask,10> rich{},minor{};
        auto pair_index=[](int x,int y){return y*(y-1)/2+x;}; // x<y
        for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)
            for(int k=0;k<5;k++)for(int l=k+1;l<5;l++){
                int z=(rows[i]>>k)&1;
                if(((rows[i]>>l)&1)!=z||((rows[j]>>k)&1)!=z||((rows[j]>>l)&1)!=z)continue;
                int line[4]={i,j,5+k,5+l};
                int label[4]={pair_index(k,l),pair_index(k,l),pair_index(i,j),pair_index(i,j)};
                int nr=0;for(int t:line)nr+=(major[t]==z);
                if(nr==4){++s;for(int t=0;t<4;t++)rich[line[t]]|=1u<<label[t];}
                if(nr==3)for(int t=0;t<4;t++)if(major[line[t]]!=z){
                    if(size[line[t]]!=3){cerr<<"invalid minority line\n";return 1;}
                    minor[line[t]]|=1u<<label[t];
                }
            }
        int amin=0;
        for(int i=0;i<10;i++){a[size[i]]+=pop(rich[i]);amin+=pop(minor[i]);}
        int A=a[3]+a[4]+a[5];
        int margin9=88*a[3]+368*a[4]+280*amin-68*h[3]-276*h[4];
        int lhs11=125*m-70*A-54*h[4]-101*h[5];
        min9=min(min9,margin9);max11=max(max11,lhs11);maxActive=max(maxActive,4*m-A);
        if(!s)maxsqfree=max(maxsqfree,m);
        if(margin9<24||lhs11>845||4*m>A+32||(!s&&m>8)){
            cerr<<"COUNTEREXAMPLE mask="<<coloring<<" margin9="<<margin9<<" lhs11="<<lhs11<<'\n';return 1;
        }
        types.insert({m,A,h[4]+2*h[5],h[4],h[5],a[3],a[4],a[5],amin});
    }
    cout<<"cycles="<<cycles<<" witness_assignments="<<assignments<<" distinct_12sets="<<sets12<<'\n';
    cout<<"color_complement_reps="<<checked<<" D_free="<<dfree<<" local_types="<<types.size()<<'\n';
    cout<<"min_margin9="<<min9<<" max_agent30_lhs11="<<max11<<" max_4m_minus_A="<<maxActive<<" max_square_free_m="<<maxsqfree<<'\n';
    if(cycles!=8400||assignments!=501600||sets12!=240100||checked!=(1u<<24)||dfree!=5535000||min9!=24||max11>845||maxActive!=32||maxsqfree!=8)return 1;
}
