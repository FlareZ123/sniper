// Exact finite K_{3,4} fractional correspondence packing proof.
// Build: c++ -O3 -std=c++17 verify-complete-bipartite-dp-agent3.cpp -o checkdp
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int R=4,T=2304,W=(T+63)/64,A=576;
struct Cover {array<int,9> p; array<U,7> m{};};
vector<Cover> C; vector<array<int,R>> perms;
vector<U> arr; vector<array<int,7>> counts;
vector<array<U,9>> safe;
unordered_map<int,int> id;
int key(array<int,9> a){int h=0;for(int x:a)h=h*R+x;return h;}
array<int,9> norm(array<int,9> a){
    array<int,3> i{0,1,2};
    sort(i.begin(),i.end(),[&](int x,int y){return a[x]<a[y];});
    array<int,9>b{};
    for(int r=0;r<3;r++)for(int j=0;j<3;j++)b[3*r+j]=a[3*r+i[j]];
    return b;
}
void prep(){
    array<int,R> p;iota(p.begin(),p.end(),0);
    do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
    for(int miss=0;miss<R;miss++){
        array<int,3> q{};int j=0;for(int i=0;i<R;i++)if(i!=miss)q[j++]=i;
        for(auto u:perms)for(auto v:perms){
            Cover c;for(int j=0;j<3;j++){c.p[j]=q[j];c.p[3+j]=u[j];c.p[6+j]=v[j];}
            for(int x=0;x<R*R*R;x++){
                int z=x,mask=0;
                for(int i=2;i>=0;i--){int a=z%R;z/=R;for(int j=0;j<3;j++)if(c.p[3*i+j]==a)mask|=1<<j;}
                for(int m=1;m<=7;m++)if((mask&m)==m)c.m[m-1]|=1ULL<<x;
            }
            id[key(c.p)]=C.size();C.push_back(c);
        }
    }
    assert(C.size()==T&&id.size()==T);
    for(auto p:perms)for(auto q:perms){U m=0;for(int i=0;i<R;i++)m|=1ULL<<((i*R+p[i])*R+q[i]);arr.push_back(m);}
    assert(arr.size()==A);
    counts.resize(T*A);safe.resize(T);
    for(int c=0;c<T;c++)for(int a=0;a<A;a++){
        auto &v=counts[c*A+a];
        for(int m=0;m<7;m++)v[m]=__builtin_popcountll(C[c].m[m]&arr[a]);
        if(v[6]==0)safe[c][a/64]|=1ULL<<(a%64);
    }
}
vector<int> reps(int base){
    vector<int> out;vector<bool>seen(T);array<int,3> u{0,1,2};
    for(int c=0;c<T;c++)if(!seen[c]){
        out.push_back(c);
        do{array<int,3> v{0,1,2};
            do{
                array<int,9> a{},b{};
                for(int i=0;i<3;i++)for(int j=0;j<3;j++){
                    int x=C[c].p[3*u[i]+j];a[3*i+j]=x==3?3:v[x];
                    x=C[base].p[3*u[i]+j];b[3*i+j]=x==3?3:v[x];
                }
                assert(id.at(key(norm(b)))==base);
                seen[id.at(key(norm(a)))]=true;
            }while(next_permutation(v.begin(),v.end()));
        }while(next_permutation(u.begin(),u.end()));
    }
    assert(all_of(seen.begin(),seen.end(),[](bool x){return x;}));
    return out;
}
bool good(int c,int a,int b,int d){
    auto &x=counts[c*A+a],&y=counts[c*A+b],&z=counts[c*A+d];
    if(x[6]+y[6]+z[6])return false;
    for(int m=1;m<7;m++)
        if(x[m-1]+y[m-1]+z[m-1] > (__builtin_popcount((unsigned)m)==1?8:4))return false;
    return true;
}
bool findlaw(array<int,4> cs,array<int,3>&law,mt19937 &rng){
    vector<int> ok;
    for(int w=0;w<9;w++){U v=~0ULL;for(int c:cs)v&=safe[c][w];
        while(v){int j=__builtin_ctzll(v);v&=v-1;ok.push_back(64*w+j);}}
    if(ok.empty())return false;
    for(int t=0;t<150;t++){
        int a=ok[rng()%ok.size()],b=ok[rng()%ok.size()],d=ok[rng()%ok.size()];
        bool f=true;for(int c:cs)if(!good(c,a,b,d)){f=false;break;}
        if(f){law={a,b,d};return true;}
    }
    shuffle(ok.begin(),ok.end(),rng);
    for(int i=0;i<(int)ok.size();i++)for(int j=i;j<(int)ok.size();j++)for(int k=j;k<(int)ok.size();k++){
        int a=ok[i],b=ok[j],d=ok[k];bool f=true;for(int c:cs)if(!good(c,a,b,d)){f=false;break;}
        if(f){law={a,b,d};return true;}
    }
    return false;
}
void obstruction(){
    array<array<int,9>,3> p={array<int,9>{0,1,2,0,1,2,0,1,2},
        array<int,9>{0,1,2,0,1,2,0,2,1},array<int,9>{0,1,2,1,0,2,0,1,2}};
    int ct=0;
    for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++){
        array<int,3> x{a,b,c},m{};
        for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)if(x[j]==p[i][3*j+k])m[i]|=1<<k;
        if(m[0]==7||m[1]==7||m[2]==7)continue;ct++;
        assert((a==1)+(b<=1)+(c>=1)==bool(m[0]&2)+((m[1]&6)==6)+((m[2]&3)==3));
    }
    assert(ct==13);cout<<"K33 obstruction verified on "<<ct<<" safe tuples\n";
}
int main(int argc,char**argv){
    obstruction();prep();int base=id.at(key({0,1,2,0,1,2,0,1,2}));auto rs=reps(base);assert(rs.size()==90);
    cout<<"types "<<T<<", second-cover orbits "<<rs.size()<<", base "<<base<<endl;
    int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):rs.size();
    mt19937 rng(421);int total=0;long long profiles=0;
    for(int idx=lo;idx<min(hi,(int)rs.size());idx++){
        int c1=rs[idx];vector<array<U,W>> uncovered(T);
        for(int a=0;a<T;a++){for(int w=a/64;w<W;w++)uncovered[a][w]=~0ULL;uncovered[a][a/64]&=~0ULL<<(a%64);}
        int laws=0;
        for(int a=0;a<T;a++)for(int w=a/64;w<W;w++)while(uncovered[a][w]){
            int b=64*w+__builtin_ctzll(uncovered[a][w]);array<int,3>law;
            if(!findlaw({base,c1,a,b},law,rng)){
                cerr<<"FAILED MIX "<<idx<<" "<<base<<" "<<c1<<" "<<a<<" "<<b<<endl;
                for(int c:{base,c1,a,b}){for(int j:C[c].p)cerr<<j<<" ";cerr<<endl;}return 1;
            }
            array<U,W>mask{};vector<int>goodcs;
            for(int c=0;c<T;c++)if(good(c,law[0],law[1],law[2])){mask[c/64]|=1ULL<<(c%64);goodcs.push_back(c);}
            assert(good(base,law[0],law[1],law[2])&&good(c1,law[0],law[1],law[2])&&good(a,law[0],law[1],law[2])&&good(b,law[0],law[1],law[2]));
            for(int c:goodcs)for(int z=c/64;z<W;z++)uncovered[c][z]&=~mask[z];
            laws++;
        }
        for(auto &row:uncovered)for(U x:row)assert(x==0);
        total+=laws;profiles+=1LL*T*(T+1)/2;
        cout<<"PASS orbit "<<idx<<" type "<<c1<<" laws "<<laws<<", cumulative "<<total<<endl;
    }
    cout<<"All "<<profiles<<" profiles in selected range certified, "<<total<<" witness laws\n";
}
