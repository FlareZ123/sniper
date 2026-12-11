// Exact signed-clique bridge census; independent signed Hamilton-path DP.
// Compile: g++ -O3 -std=c++17 LiftBridge66.cpp -o liftbridge66
// Run: ./liftbridge66 10
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <unordered_set>
#include <vector>
using U=uint64_t; using I=int64_t;
constexpr int MAXN=10, MAXS=1<<MAXN;
int edge(int i,int j){if(i>j)std::swap(i,j);return j*(j-1)/2+i;}
int ed(U g,int i,int j){return (g>>edge(i,j))&1;}
int pop(int x){return __builtin_popcount((unsigned)x);}
int low(int x){return __builtin_ctz((unsigned)x);}
U canon(U g,int n){
    int adj[MAXN]={};for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(ed(g,i,j))adj[i]|=1<<j,adj[j]|=1<<i;
    struct Part {int k=0,c[MAXN]={};};
    Part initial;for(int d=0;d<n;d++){int mask=0;for(int i=0;i<n;i++)if(pop(adj[i])==d)mask|=1<<i;if(mask)initial.c[initial.k++]=mask;}
    auto refine=[&](Part p){
        while(true){Part q;
            for(int j=0;j<p.k;j++){
                int mask=p.c[j];if(pop(mask)==1){q.c[q.k++]=mask;continue;}
                std::pair<U,int> sig[MAXN];int t=0;
                for(int M=mask;M;M&=M-1){int v=low(M);U key=0;for(int i=0;i<p.k;i++)key=(key<<4)|pop(adj[v]&p.c[i]);sig[t++]={key,v};}
                std::sort(sig,sig+t);for(int a=0,b;a<t;a=b){int cell=1<<sig[a].second;for(b=a+1;b<t&&sig[b].first==sig[a].first;b++)cell|=1<<sig[b].second;q.c[q.k++]=cell;}
            }
            if(q.k==p.k)return q;p=q;
        }
    };
    U best=~U(0);auto rec=[&](auto&&self,Part p)->void{
        p=refine(p);if(p.k==n){U h=0;for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(adj[low(p.c[i])]&p.c[j])h|=U(1)<<edge(i,j);best=std::min(best,h);return;}
        int c=-1;for(int i=0;i<p.k;i++)if(pop(p.c[i])>1&&(c<0||pop(p.c[i])<pop(p.c[c])))c=i;
        int seen=0;for(int M=p.c[c];M;M&=M-1){int v=low(M);bool twin=false;for(int T=seen;T;T&=T-1){int w=low(T);if((adj[v]&~((1<<v)|(1<<w)))==(adj[w]&~((1<<v)|(1<<w)))){twin=true;break;}}
            if(twin)continue;seen|=1<<v;Part q;for(int j=0;j<p.k;j++){if(j!=c)q.c[q.k++]=p.c[j];else{q.c[q.k++]=1<<v;q.c[q.k++]=p.c[j]^(1<<v);}}self(self,q);
        }
    };rec(rec,initial);return best;
}
std::vector<U> graphs(int n){
    std::vector<U> v={0};for(int k=1;k<=n;k++){std::unordered_set<U> s;
        for(U g:v)for(U a=0;a<(U(1)<<(k-1));a++)s.insert(canon(g|(a<<((k-1)*(k-2)/2)),k));
        v.assign(s.begin(),s.end());std::sort(v.begin(),v.end());std::cerr<<"rooted gauge order "<<k<<": "<<v.size()<<"\n";
    }return v;
}
struct Checker {
    int n,full; int sign[MAXN][MAXN]; int dp[MAXS][MAXN];
    I badcycle[MAXS],allowed[MAXS],odd[MAXS],even[MAXS],good[MAXS];
    I fact[MAXN+1];
    explicit Checker(int n_):n(n_),full((1<<n)-1){fact[0]=1;for(int i=1;i<=n;i++)fact[i]=i*fact[i-1];}
    bool load(U g){
        for(int i=0;i<n;i++)for(int j=0;j<n;j++)sign[i][j]=(i==0||j==0||i==j)?1:(ed(g,i-1,j-1)?-1:1);
        // Every switching-isomorphism class has a root minimizing the number
        // of negative triangles through that root. Discarding nonminimal
        // roots cannot omit a class; ties are all retained.
        int t[MAXN]={};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(sign[i][j]*sign[j][k]*sign[k][i]<0)++t[i],++t[j],++t[k];
        for(int i=1;i<n;i++)if(t[i]<t[0])return false;
        return true;
    }
    void run(){
        badcycle[0]=allowed[0]=0;odd[0]=even[0]=good[0]=1;
        for(int S=1;S<=full;S++){
            int i=low(S),R=S^(1<<i),k=pop(S);
            if(!R){dp[S][i]=1;badcycle[S]=allowed[S]=odd[S]=even[S]=good[S]=0;continue;}
            int signedSum=0;
            for(int J=R;J;J&=J-1){int j=low(J),T=S^(1<<j);int sum=0;
                if(T==(1<<i))sum=sign[i][j];
                else for(int K=T^(1<<i);K;K&=K-1){int a=low(K);sum+=dp[T][a]*sign[a][j];}
                dp[S][j]=sum;signedSum+=sum*sign[j][i];
            }
            // Negative oriented Hamiltonian cycles; length 2 is a doubled edge.
            if(k==2){badcycle[S]=0;allowed[S]=1;}
            else {assert((fact[k-1]-signedSum)%2==0);badcycle[S]=(fact[k-1]-signedSum)/2;allowed[S]=k%2?badcycle[S]:fact[k-1]-badcycle[S];}
            assert(badcycle[S]>=0&&allowed[S]>=0);
            // Cycle cover DP: select the component containing the least label.
            I a=0,b=0,c=0;
            for(int J=R;J;J=(J-1)&R){int T=J|(1<<i),U=S^T;
                if(pop(T)%2)a+=badcycle[T]*odd[U];else b+=badcycle[T]*even[U];
                c+=allowed[T]*good[U];
            }
            odd[S]=a;even[S]=b;good[S]=c;
        }
    }
    I pure() const {I z=odd[full]-even[full];for(int i=0;i<n;i++)z+=odd[full^(1<<i)];return z;}
    I bridge() const {I z=good[full];for(int i=0;i<n;i++)z+=good[full^(1<<i)];return z;}
    I near() const {I z=0;for(int S=0;S<full;S++)z+=good[S]*fact[n-pop(S)];return z;}
    I top() const {return good[full];}
};
int main(int argc,char**argv){
    int n=argc>1?std::atoi(argv[1]):10;assert(n>=2&&n<=MAXN);
    auto gs=graphs(n-1);Checker c(n);I checked=0,minPure=std::numeric_limits<I>::max(),minBridge=minPure,minNear=minPure,minH=minPure;
    I badPure=0,badBridge=0,badNear=0,badH=0;
    c.load(0);c.run();const I refBridge=c.bridge(),refNear=c.near(),refH=refNear+c.top();
    U pureWitness=0,bridgeWitness=0,nearWitness=0,hWitness=0;
    for(U g:gs){if(!c.load(g))continue;c.run();++checked;I p=c.pure(),b=c.bridge()-refBridge,m=c.near()-refNear,H=m+c.top()-(refH-refNear);
        if(n%2==0){badPure+=p<0;badBridge+=b<0;if(p<minPure)minPure=p,pureWitness=g;if(b<minBridge)minBridge=b,bridgeWitness=g;}
        badNear+=m<0;badH+=H<0;if(m<minNear)minNear=m,nearWitness=g;if(H<minH)minH=H,hWitness=g;
        if(checked%20000==0)std::cerr<<"checked "<<checked<<"\n";
    }
    std::cout<<"n="<<n<<" rooted="<<gs.size()<<" minimum-root checked="<<checked<<"\n";
    if(n%2==0)std::cout<<"pure min="<<minPure<<" bad="<<badPure<<" sign="<<pureWitness<<"; bridge min="<<minBridge<<" bad="<<badBridge<<" sign="<<bridgeWitness<<"\n";
    std::cout<<"near min="<<minNear<<" bad="<<badNear<<" sign="<<nearWitness<<"; H min="<<minH<<" bad="<<badH<<" sign="<<hWitness<<"\n";
    std::cout<<"baseline bridge="<<refBridge<<" near="<<refNear<<" H="<<refH<<"\n";
    return (badPure||badBridge||badNear||badH)?1:0;
}
