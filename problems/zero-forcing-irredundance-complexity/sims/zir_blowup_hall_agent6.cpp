#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int pop(U a){return __builtin_popcount(a);}
int first(U a){return __builtin_ctz(a);}
struct Result {int value; int tau; U witness; long long maxima; int min_t;};
struct Solver {
    int n; U all; vector<U> adj, neigh; vector<uint8_t> good;
    Solver(vector<U> a):n(a.size()),all((1u<<n)-1),adj(a),neigh(1u<<n),good(1u<<(2*n)){
        for(U x=1;x<=all;x++){U b=x&-x;neigh[x]=neigh[x^b]|adj[first(b)];}
    }
    U peel(U rows,U allowed)const{
        bool changed=true;
        while(changed){changed=false;
            for(U r=rows;r;r&=r-1){U a=adj[first(r)]&allowed;
                if(a && !(a&(a-1))){allowed^=a;changed=true;}
            }
        }
        return allowed;
    }
    bool feasible(U E,U A,U B,U C)const{
        U R=all&~(E|neigh[E|A]);
        if(!R)return true;
        for(U c=C;c;c&=c-1){U b=c&-c;if(!(peel(R,B|b)&b))return false;}
        return true;
    }
    Result solve(){
        U N=1u<<(2*n);
        int alpha=0;
        for(U E=0;E<=all;E++)if(!(neigh[E]&E))alpha=max(alpha,pop(E));
        Result ans{3*n,n-alpha,0,0,3};
        // Test all selected states. Descending order makes extension entries available.
        for(U state=N;state-- >0;){
            U E=0,A=0,B=0,C=0;
            for(int i=0;i<n;i++){
                switch((state>>(2*i))&3){case 0:E|=1u<<i;break;case 1:A|=1u<<i;break;case 2:B|=1u<<i;break;case 3:C|=1u<<i;break;}
            }
            // Heredity: if any extension succeeds, this state does too and isn't maximal.
            bool extends=false;
            for(U r=all^C;r;r&=r-1)if(good[state+(1u<<(2*first(r)))]){extends=true;break;}
            if(extends){good[state]=1;continue;}
            if(!feasible(E,A,B,C))continue;
            good[state]=1;
            ans.maxima++;
            // Exact restrictions used only for validation, not pruning.
            assert(!(neigh[E]&(E|A)));
            int val=pop(A)+2*pop(B)+3*pop(C);
            if(val<ans.value){ans.value=val;ans.witness=state;}
            U und=all&~(E|neigh[E]); U rows=und&~neigh[A];
            for(U a=A;a;a&=a-1){U b=a&-a;int private_rows=0;
                for(U r=und;r;r&=r-1)private_rows+=((adj[first(r)]&A)==b);
                assert(private_rows>=2);
            }
            // Every subset of B satisfies Hall on the residual row set.
            for(U b=B;b;b=(b-1)&B)assert(pop(neigh[b]&rows)>=pop(b));
            int d=pop(A)*2+pop(B), gap=alpha-pop(E);
            assert(d<=pop(und));
            if(gap==0)assert(d==0);
            else ans.min_t=max(ans.min_t,(d+gap-1)/gap);
        }
        return ans;
    }
};
int main(){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    int n,cases=0;long long maxima=0;int best_min_t=3;
    while(cin>>n){vector<U>a(n);for(auto& x:a)cin>>x;
        if(n<2||n>14||find(a.begin(),a.end(),0)!=a.end())continue;
        Solver sol(a);auto r=sol.solve();cases++;maxima+=r.maxima;
        if(r.min_t>best_min_t){best_min_t=r.min_t;cerr<<"NEW t "<<best_min_t<<" n "<<n<<" val "<<r.value<<" tau "<<r.tau<<" state "<<r.witness<<" adj";for(U x:a)cerr<<" "<<x;cerr<<"\n";}
        if(r.value<3*r.tau){cout<<"COUNTEREXAMPLE n "<<n<<" zir "<<r.value<<" tau "<<r.tau<<" state "<<r.witness<<" adj";for(U x:a)cout<<" "<<x;cout<<"\n";}
        if(cases%100==0)cerr<<cases<<" cases; "<<maxima<<" maximal states\n";
    }
    cout<<"TOTAL "<<cases<<" "<<maxima<<" max threshold "<<best_min_t<<"\n";
}
