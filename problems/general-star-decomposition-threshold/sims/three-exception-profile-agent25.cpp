// Exact exceptional-pair profile enumeration, Agent25 2026-12-04.
// Usage: ./three-exception-profile K [first-common-profile [last-common-profile-exclusive]]
// K is the number of singly exceptional pairs (0..3).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U = uint64_t;
struct Witness { array<int,3> state; int D,A; };
struct Strategy { array<int,3> mode; vector<Witness> witnesses; };
struct CommonProfile { vector<int> types; array<int,6> rem; };
int k;
vector<int> normal_multi;
vector<pair<int,int>> common_types;
vector<CommonProfile> common_profiles;
vector<Strategy> strategies;
uint64_t leaves=0, unsafe=0, nodes=0;
array<uint64_t,3> dummy{};
inline int pc(U x){return __builtin_popcountll(x);}
inline int gap(int p){return 2*(p/6)+min(p%6,2);}
void make_strategies(){
    // Mode 0/1: two fixed slots on that endpoint. Mode 2: shared/union slots.
    // State 0 absent, 1 both fixed slots or shared-only, 2 shared+union.
    for(int a=0;a<(k>0?3:2);a++)for(int b=0;b<(k>1?3:2);b++)
    for(int c=0;c<(k>2?3:2);c++){
        Strategy s; s.mode={a,b,c};
        for(int x=0;x<(a==2?3:2);x++)for(int y=0;y<(b==2?3:2);y++)
        for(int z=0;z<(c==2?3:2);z++){
            Witness w;w.state={x,y,z}; w.D=0;w.A=0;
            for(int i=0;i<3;i++){
                int m=s.mode[i],q=w.state[i];
                if(!q)continue;
                if(m<2){w.D+=3;w.A+=5;}
                else if(q==1){w.D+=2;w.A+=2;}
                else {w.D-=2;w.A+=10;}
            }
            if(w.D>=4)s.witnesses.push_back(w);
        }
        // Check the all-present obstruction before smaller ones.
        sort(s.witnesses.begin(),s.witnesses.end(),[](auto&x,auto&y){return x.D>y.D;});
        strategies.push_back(s);
    }
}
inline bool safe(const array<U,6>&B){
    U odd=B[0]^B[1]^B[2]^B[3]^B[4]^B[5];
    U both[3], either[3];
    for(int i=0;i<3;i++){both[i]=B[2*i]&B[2*i+1];either[i]=B[2*i]|B[2*i+1];}
    for(const Strategy &s:strategies){
        bool ok=true;
        for(const Witness&w:s.witnesses){
            U W=0;
            for(int i=0;i<3;i++)if(w.state[i]){
                if(s.mode[i]<2)W|=B[2*i+s.mode[i]];
                else W|=(w.state[i]==1?both[i]:either[i]);
            }
            int C=-w.A;
            for(int j=0;j<6;j++)C+=pc(W&B[j]);
            int P=pc(W&odd);
            // Necessary condition for a Hall obstruction: C+g(P)<=D-4.
            if(C+gap(P)<=w.D-4){ok=false;break;}
        }
        if(ok)return true;
    }
    return false;
}
void check_leaf(array<U,6> B, const array<int,6>&rem, int used){
    for(int j=0;j<6;j++){
        U bits=((U(1)<<rem[j])-1)<<used;
        B[j]|=bits; used+=rem[j];
    }
    ++leaves;
    if(!safe(B)){
        ++unsafe;
        cerr<<"UNSAFE";
        for(U x:B)cerr<<" "<<x;
        cerr<<"\n";
        exit(1);
    }
}
void enumerate_normal(int idx,array<int,6>&rem,array<U,6>&B,int used){
    ++nodes;
    if(idx==(int)normal_multi.size()){check_leaf(B,rem,used);return;}
    int m=normal_multi[idx],cap=5;
    for(int j=0;j<6;j++)if(m>>j&1)cap=min(cap,rem[j]);
    // First zero, then add a single resource of this type before each next branch.
    enumerate_normal(idx+1,rem,B,used);
    for(int q=1;q<=cap;q++){
        U bit=U(1)<<(used+q-1);
        for(int j=0;j<6;j++)if(m>>j&1){--rem[j];B[j]|=bit;}
        enumerate_normal(idx+1,rem,B,used+q);
    }
    if(cap){
        U bits=((U(1)<<cap)-1)<<used;
        for(int j=0;j<6;j++)if(m>>j&1){rem[j]+=cap;B[j]^=bits;}
    }
}
void enumerate_common(int start,int seen,vector<int>&cur){
    if(seen==(1<<k)-1){
        array<int,6> rem;rem.fill(5);
        for(int m:cur)for(int j=0;j<6;j++)if(m>>j&1)--rem[j];
        common_profiles.push_back({cur,rem});return;
    }
    for(int idx=start;idx<(int)common_types.size();idx++){
        auto [m,mask]=common_types[idx];
        if(!(mask&seen)){cur.push_back(m);enumerate_common(idx+1,seen|mask,cur);cur.pop_back();}
    }
}
int main(int argc,char**argv){
    if(argc<2)return 2;
    k=atoi(argv[1]);assert(0<=k&&k<=3);
    for(int m=1;m<64;m++){
        if(pc(m)>4)continue;
        int b=0;for(int i=0;i<3;i++)if((m>>(2*i)&3)==3)b|=1<<i;
        if(!b){if(pc(m)>=2)normal_multi.push_back(m);}
        else if(!(b&~((1<<k)-1)))common_types.emplace_back(m,b);
    }
    sort(normal_multi.begin(),normal_multi.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});
    vector<int> cur;enumerate_common(0,0,cur);make_strategies();
    int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):(int)common_profiles.size();
    assert(0<=start&&start<=end&&end<=(int)common_profiles.size());
    for(int i=start;i<end;i++){
        auto p=common_profiles[i];array<U,6>B{};int used=0;
        for(int m:p.types){U bit=U(1)<<used++;for(int j=0;j<6;j++)if(m>>j&1)B[j]|=bit;}
        enumerate_normal(0,p.rem,B,used);
    }
    cout<<"K "<<k<<" COMMON_PROFILES "<<common_profiles.size()<<" RANGE "<<start<<" "<<end
        <<" STRATEGIES "<<strategies.size()<<" LEAVES "<<leaves<<" NODES "<<nodes<<" UNSAFE "<<unsafe<<"\n";
    if(start==0&&end==(int)common_profiles.size()){
        const uint64_t expected[4]={13195272,29882384,68708062,163172752};
        if(leaves!=expected[k])return 3;
    }
}
