// Exact four-atom, six-local, 17-coordinate indicator-column exclusion.
// g++ -O3 -std=c++17 verify_four_atom6_22.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using Weight = array<int,4>;
using Count = array<int,16>;
using Key = uint64_t;
constexpr Key HI = 0x888888888888888ULL;
struct Type {array<int,6> g; Key s;};
vector<Type> types;
vector<int> lookup(1<<24,-1);
vector<Count> maps;
vector<Key> rem;
Count d{};
int dot[16][16];
long long tests=0;
Key sig(const Count& c,int extra=0){
    Key s=0; for(int i=1;i<=15;i++) s|=Key(min(c[i],6)+extra)<<(4*(i-1)); return s;
}
bool avail(Key D,Key S){return ((D-S)&HI)==HI;}
void genTypes(array<int,6>&g,int i,int lo){
    if(i==6){Count c{};int key=0;for(int a:g){c[a]++;key=16*key+a;}
        lookup[key]=int(types.size());types.push_back({g,sig(c)});return;}
    for(int a=lo;a<=15;a++){g[i]=a;genTypes(g,i+1,a);}
}
// All entries and Schur complements are computed with arbitrary precision integers.
// Replacing a positive-pivot tail by d*tail-v*v^T preserves PSD equivalence.
bool psd(const Type&t,const Weight&w){
    tests++; int la[6]{},a[6];cpp_int A[6][6];
    for(int i=0;i<6;i++){
        for(int b=0;b<4;b++)if(t.g[i]&(1<<b))la[i]+=w[b];
        a[i]=dot[t.g[0]][t.g[i]];
    }
    for(int i=0;i<6;i++)for(int j=0;j<6;j++){
        int x=2*la[0]*dot[t.g[i]][t.g[j]];
        if(i==0)x+=10*la[0]*a[j];if(j==0)x+=10*la[0]*a[i];
        if(i==0&&j==0)x+=8*la[0]*a[0];
        if(i>0)x+=2*la[i]*a[j];if(j>0)x+=2*la[j]*a[i];
        if(i==j&&i>0)x+=8*la[i]*a[i];A[i][j]=x;
    }
    for(int p=0;p<6;p++){
        cpp_int v=A[p][p]; if(v<0)return false;
        if(v==0){for(int j=p+1;j<6;j++)if(A[p][j]!=0)return false;continue;}
        for(int i=p+1;i<6;i++)for(int j=i;j<6;j++){
            cpp_int x=v*A[i][j]-A[p][i]*A[p][j];A[i][j]=A[j][i]=x;
        }
    }return true;
}
set<Key> badS(const Weight&w){
    set<Key> bad;for(const auto&t:types)if(!bad.count(t.s)&&!psd(t,w))bad.insert(t.s);return bad;
}
// Every uniform-bad pattern can be relabelled to have singleton 1 four times
// and complementary mask 14 once, with one additional mask containing atom 1.
void genD(int i,int r){
    if(i==16){if(r)return;
        if(d[1]<4||d[14]<1)return;
        bool extra=d[1]>=5;for(int j=3;j<=15;j+=2)extra|=d[j]>0;
        if(!extra)return;
        for(auto&p:maps)for(int j=1;j<=15;j++){
            if(d[j]<d[p[j]])break;if(d[j]>d[p[j]])return;
        }
        rem.push_back(sig(d,8));return;
    }
    int lo=i==1?4:i==14?1:0;
    if(i<14)r--; // reserve one coordinate for mask 14
    for(int x=lo;x<=r;x++){d[i]=x;genD(i+1,r-x+(i<14?1:0));}
}
void genAvail(vector<int>&a,Count&c,int i,int lo,int key){
    if(i==6){assert(lookup[key]>=0);a.push_back(lookup[key]);return;}
    for(int g=lo;g<=15;g++)if(c[g]){c[g]--;genAvail(a,c,i+1,g,key*16+g);c[g]++;}
}
int main(){
    for(int i=0;i<16;i++)for(int j=0;j<16;j++)dot[i][j]=__builtin_popcount(i&j);
    array<int,6> g{};for(int a=1;a<=15;a++){g[0]=a;genTypes(g,1,1);}
    assert(types.size()==174420);
    array<int,4> p{0,1,2,3};do{Count m{};for(int i=0;i<16;i++)for(int j=0;j<4;j++)if(i&(1<<j))m[i]|=1<<p[j];maps.push_back(m);}while(next_permutation(p.begin()+1,p.end()));
    set<Key> expected;for(int a:{1,2,4,8})for(int b=1;b<=15;b++)if(a&b){Count c{};c[a]=4;c[15^a]++;c[b]++;expected.insert(sig(c));}
    auto bad=badS({1,1,1,1});assert(bad==expected&&bad.size()==32);cout<<"uniform bad supports: "<<bad.size()<<endl;
    genD(1,17);assert(rem.size()==1660553);cout<<"fixed-atom representatives: "<<rem.size()<<endl;
    const vector<Weight> first={
      {4,3,3,3},{5,4,4,4},{6,5,5,5},{4,3,4,3},{4,3,3,4},{4,4,3,4},{4,3,4,4},
      {5,5,4,4},{5,4,5,4},{5,4,4,5},{5,4,5,5},{6,6,5,5},{6,5,6,5},{6,5,5,6}};
    const vector<size_t> expectedCounts={337778,234356,227583,226897,23927,23818,14512,14508,14455,10870,10714,10713,10708,10328};
    for(size_t i=0;i<first.size();i++){
        auto B=badS(first[i]);rem.erase(remove_if(rem.begin(),rem.end(),[&](Key D){for(Key S:B)if(avail(D,S))return false;return true;}),rem.end());
        assert(rem.size()==expectedCounts[i]);cout<<"stage 1 weight "<<i+1<<": "<<rem.size()<<endl;
    }
    // Counts above 6 are immaterial for availability of six-coordinate types.
    vector<vector<int>> av;for(Key D:rem){Count c{};for(int j=1;j<=15;j++)c[j]=int((D>>(4*(j-1)))&7);vector<int>a;for(int j=1;j<=15;j++)if(c[j]){c[j]--;genAvail(a,c,1,1,j);c[j]++;}av.push_back(move(a));}
    vector<int> left;for(size_t i=0;i<rem.size();i++)left.push_back(int(i));
    const vector<Weight> second={
      {2,1,2,2},
      {3,2,3,3},
      {4,2,3,3},
      {4,2,3,4},
      {5,3,4,4},
      {5,3,4,5},
      {5,3,5,4},
      {6,3,5,5},
      {6,4,5,5},
      {6,4,5,6},
      {6,4,6,5},
      {6,5,4,5},
      {7,4,6,6},
      {7,4,6,7},
      {7,5,5,6},
      {7,5,6,6},
      {7,5,6,7},
      {7,5,7,6},
      {7,6,5,6},
      {7,6,6,6},
      {7,6,6,7},
      {7,6,7,6},
      {7,6,7,7},
      {14,10,11,15},
      {14,11,10,15},
      {15,10,11,14},
      {15,11,10,14},
      {15,10,12,13},
      {15,10,13,12},
      {15,12,10,13},
      {14,10,11,14},
      {14,11,10,14},
      {14,10,12,15},
      {15,10,12,14},
      {15,10,14,12},
      {15,11,12,13},
      {15,11,13,12},
      {15,12,11,13},
      {27,22,22,29},
      {29,22,22,27},
      {29,27,22,22},
      {57,45,47,51},
      {57,45,51,47},
      {57,47,45,51},
      {57,47,51,45},
      {57,51,47,45},
      {14,11,12,13},
      {14,11,13,12},
      {14,12,11,13},
      {14,12,13,11},
      {28,23,24,26},
      {28,23,26,24},
      {27,22,25,25},
      {27,25,22,25},
      {14,9,13,15},
      {15,9,13,14},
      {15,9,14,13},
      {13,9,12,15},
      {15,9,12,13},
      {14,8,14,15},
      {15,8,14,14},
      {27,20,25,29},
      {29,20,25,27},
      {27,21,23,29},
      {29,21,23,27},
      {57,40,50,52},
      {14,10,13,14},
      {14,10,14,13},
      {14,11,12,12},
      {14,12,12,11},
      {28,23,23,25},
      {28,23,25,23},
      {14,12,12,13},
      {14,13,12,12},
      {13,11,12,13},
      {13,12,11,13},
      {54,46,49,51},
      {54,49,46,51},
      {14,11,12,14}};
    for(size_t i=0;i<second.size();i++){
        vector<signed char> cache(types.size(),-1);
        left.erase(remove_if(left.begin(),left.end(),[&](int k){for(int j:av[k]){
            if(cache[j]<0)cache[j]=psd(types[j],second[i]);if(!cache[j])return false;
        }return true;}),left.end());
        if(i+1==second.size()-1){assert(left.size()==2);cout<<"penultimate residuals: "<<left.size()<<endl;}
    }
    assert(left.empty());cout<<"PASS: all patterns covered; exact PSD tests "<<tests<<endl;
}
