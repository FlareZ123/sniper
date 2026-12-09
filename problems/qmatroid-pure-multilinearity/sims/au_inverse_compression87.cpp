// Exact binary 4-space inverse-affine classification in GF(512).
// C++17; keep assertions enabled. No randomized choices.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int M=9, N=1<<M, MOD=529;
int inv[N];
int mul(int a,int b){
    int c=0;
    while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=MOD;}
    return c;
}
int parity(int x){return __builtin_parity((unsigned)x);}
int affine_rank(const vector<int>& S){
    array<int,M> pivot{};
    int rank=0;
    for(int s:S)if(s){
        int row=(inv[s]<<1)|1;
        for(int b=M;b>0;--b)if((row>>b)&1){
            if(pivot[b-1])row^=pivot[b-1];
            else {pivot[b-1]=row;++rank;row=0;break;}
        }
        if(row==1)return -1;
    }
    return rank;
}
vector<int> canonical(const vector<int>& S){
    vector<int> best=S;sort(best.begin(),best.end());
    for(int s:S)if(s&&s!=1){
        vector<int> t;for(int a:S)t.push_back(mul(a,inv[s]));
        sort(t.begin(),t.end());if(t<best)best=t;
    }
    return best;
}
long total=0, passing=0;
map<vector<int>,int> orbit_count;
void enumerate(int j,int last,int used,const vector<int>& S){
    if(j==4){
        ++total;
        int r=affine_rank(S);
        if(r<0)return;
        ++passing;assert(r==9);
        int solutions=0;
        for(int c=0;c<N;++c){
            bool good=true;
            for(int s:S)if(s&&!parity(c&inv[s])){good=false;break;}
            if(good)++solutions;
        }
        assert(solutions==1);
        ++orbit_count[canonical(S)];
        return;
    }
    // Unique reversed RREF: highest pivots strictly increase; lower
    // earlier pivot coordinates zero; all lower nonpivots arbitrary.
    for(int p=last+1;p<M-(4-j-1);++p)
        for(int v=1<<p;v<(1<<(p+1));++v)if(!(v&used)){
            vector<int> T=S;for(int s:S)T.push_back(s^v);
            enumerate(j+1,p,used|(1<<p),T);
        }
}
int main(){
    for(int a=1;a<N;++a){
        int count=0;
        for(int b=1;b<N;++b)if(mul(a,b)==1){inv[a]=b;++count;}
        assert(count==1);
    }
    enumerate(1,0,1,{0,1});
    assert(total==97155 && passing==540 && orbit_count.size()==36);
    cout<<"normalized="<<total<<" passing="<<passing<<" orbits="<<orbit_count.size()<<"\n";
    for(auto const& [S,c]:orbit_count){
        assert(c==15);cout<<"orbit";for(int a:S)cout<<" "<<a;cout<<"\n";
    }
    vector<int> bad={9,139,187,314,392};
    int sum=0;for(int a:bad)sum^=inv[a];assert(sum==0);
    cout<<"five-term witness obstruction PASS\n";
}
