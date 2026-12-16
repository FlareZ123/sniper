// Exact all-positive vertex certificate for the six-label packing refinement.
// C++17: g++ -O3 -std=c++17 weighted-six-agent38.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=1000003,N=15;
using Row=array<int,N+1>;
struct Basis {
    array<Row,N> rows{};
    array<bool,N> used{};
    int rank=0,det=1,sign=1;
};
int inv[P],edges[6][6],k,n,cycle_mask;
vector<Row> tri,five;
Row total,cycle;
vector<int> freeid;
uint64_t nodes,bases,candidate,valid;
int mul(int a,int b){return int((int64_t)a*b%P);}
int sub(int a,int b){int c=a-b;return c<0?c+P:c;}
int pop(int a){return __builtin_popcount((unsigned)a);}

// Echelon insertion over F_P. Pivot permutation sign and pivot product
// recover the determinant of a full square basis before normalization.
bool insert(Basis& B,Row a){
    for(int j=0;j<n;++j) if(a[j]){
        if(B.used[j]){
            int t=a[j];a[j]=0;
            for(int l=j+1;l<=n;++l)a[l]=sub(a[l],mul(t,B.rows[j][l]));
        }else{
            int pivot=a[j];B.det=mul(B.det,pivot);
            for(int l=j+1;l<n;++l)if(B.used[l])B.sign=-B.sign;
            a[j]=1;
            for(int l=j+1;l<=n;++l)a[l]=mul(a[l],inv[pivot]);
            B.rows[j]=a;B.used[j]=true;++B.rank;return true;
        }
    }
    return false;
}
void check(const Basis& B){
    ++bases;
    int D=B.det;if(B.sign<0)D=P-D;
    int den=abs(D<=P/2?D:D-P);
    // Hadamard bound in manuscript is strictly below P/2.
    assert(den>0&&den<500000);
    array<int,N> num{},sol{};
    for(int j=n-1;j>=0;--j){
        int x=B.rows[j][n];
        for(int l=j+1;l<n;++l)x=sub(x,mul(B.rows[j][l],sol[l]));
        sol[j]=x;num[j]=mul(x,den);
        if(num[j]<=0||num[j]>=den)return;
    }
    ++candidate;
    auto lhs=[&](const Row& a){int s=0;for(int j=0;j<n;++j)s+=a[j]*num[j];return s;};
    for(auto& a:tri)if(lhs(a)>a[n]*den)return;
    for(auto& a:five)if(lhs(a)>a[n]*den)return;
    if(lhs(total)>total[n]*den)return;
    if(cycle_mask&&lhs(cycle)>cycle[n]*den)return;
    // Every actual positive vertex reaching here is in the exceptional
    // family. Accepting any spurious modular candidates would only make
    // this test harder; the inequalities and pattern are integer checks.
    ++valid;
    assert(k==0&&n==15);
    int centers=0;
    for(int v=0;v<6;++v){
        bool ok=true;
        for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)
            if(4*num[edges[i][j]]!=(i==v||j==v?3:2)*den)ok=false;
        if(ok){
            ++centers;
            for(int j=0;j<6;++j)if(j!=v)assert(!(cycle_mask>>edges[v][j]&1));
        }
    }
    assert(centers==1);
}
void dfs(const Basis& B,int start){
    ++nodes;int rem=n-B.rank;
    if(!rem){check(B);return;}
    if((int)tri.size()-start<rem)return;
    for(int i=start;i<=(int)tri.size()-rem;++i){
        Basis C=B;if(insert(C,tri[i]))dfs(C,i+1);
    }
}
using Perm=array<int,6>;
int perm_edges(int mask,const Perm& p){
    int t=0;for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)
        if(mask>>edges[i][j]&1)t|=1<<edges[p[i]][p[j]];
    return t;
}
int perm_vertices(int mask,const Perm& p){
    int t=0;for(int i=0;i<6;++i)if(mask>>i&1)t|=1<<p[i];return t;
}
void run(bool with_cycle){
    nodes=bases=candidate=valid=0;
    for(k=0;k<=3;++k){
        n=N-k;int match=0;
        for(int j=0;j<k;++j)match|=1<<edges[2*j][2*j+1];
        freeid.clear();for(int e=0;e<N;++e)if(!(match>>e&1))freeid.push_back(e);
        auto edge_row=[&](int em,int rhs){
            Row a{};for(int j=0;j<n;++j)a[j]=em>>freeid[j]&1;
            a[n]=rhs-pop(em&match);return a;
        };
        auto clique_mask=[&](int mask){
            int em=0;for(int i=0;i<6;++i)if(mask>>i&1)
                for(int j=i+1;j<6;++j)if(mask>>j&1)em|=1<<edges[i][j];
            return em;
        };
        tri.clear();five.clear();
        for(int m=0;m<64;++m)if(pop(m)==3)tri.push_back(edge_row(clique_mask(m),2));
        for(int i=0;i<6;++i)five.push_back(edge_row(clique_mask(63^(1<<i)),6));
        total=edge_row(clique_mask(63),9);
        vector<Perm> autom;Perm p={0,1,2,3,4,5};
        do{if(perm_edges(match,p)==match)autom.push_back(p);}while(next_permutation(p.begin(),p.end()));
        vector<int> allcycles;
        if(!with_cycle)allcycles.push_back(0);
        else for(int a=0;a<6;++a)for(int b=a+1;b<6;++b)
            for(int c=b+1;c<6;++c)for(int d=c+1;d<6;++d){
                int es=clique_mask((1<<a)|(1<<b)|(1<<c)|(1<<d));
                allcycles.push_back(es^(1<<edges[a][b])^(1<<edges[c][d]));
                allcycles.push_back(es^(1<<edges[a][c])^(1<<edges[b][d]));
                allcycles.push_back(es^(1<<edges[a][d])^(1<<edges[b][c]));
            }
        int masks=0,cycles=0;
        uint64_t oldnodes=nodes,oldbases=bases,oldcand=candidate,oldvalid=valid;
        for(int cm:allcycles){
            if(pop(cm&match)>=2)continue; // other positive cycle edges would violate <=2
            bool canonical=true;vector<Perm> stab;
            for(auto& p:autom){int t=perm_edges(cm,p);if(t<cm){canonical=false;break;}if(t==cm)stab.push_back(p);}
            if(!canonical)continue;
            ++cycles;cycle_mask=cm;cycle=edge_row(cm,2);
            for(int m=0;m<64;++m){
                bool canonical=true;for(auto& p:stab)if(perm_vertices(m,p)<m){canonical=false;break;}
                if(!canonical)continue;
                ++masks;
                for(int t=0;t<=1;++t){
                    Basis B;bool ok=true;
                    if(with_cycle)ok=insert(B,cycle);
                    for(int i=0;i<6;++i)if(m>>i&1)ok=ok&&insert(B,five[i]);
                    if(t)ok=ok&&insert(B,total);
                    if(ok)dfs(B,0);
                }
            }
        }
        cout<<"cycle="<<with_cycle<<" k="<<k<<" cycle-orbits="<<cycles<<" masks="<<masks
            <<" nodes="<<nodes-oldnodes<<" bases="<<bases-oldbases<<" positive-modular="<<candidate-oldcand
            <<" feasible="<<valid-oldvalid<<endl;
    }
    if(!with_cycle){assert(nodes==12133143&&bases==3670125&&candidate==7692&&valid==1);}
    else{assert(nodes==91176880&&bases==30779111&&candidate==3127&&valid==4);}
}
int main(){
    for(int d=2;d*d<=P;++d)assert(P%d!=0);
    inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-mul(P/i,inv[P%i]);
    int id=0;for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)edges[i][j]=edges[j][i]=id++;
    run(false);run(true);
    cout<<"PASS"<<endl;
}
