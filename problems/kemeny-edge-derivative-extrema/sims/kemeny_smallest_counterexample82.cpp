// Exact connected graph6 verifier for the smallest path-minimum counterexample.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <utility>
using I=__int128_t;
using U=uint64_t;
using namespace std;
constexpr int MAXN=10;
constexpr I LIM=1000000000000LL;
struct Graph {
    int n,q=0;
    array<unsigned,MAXN> nbr{};
    array<int,MAXN> deg{};
    void parse(const string &line,int expected) {
        n=expected;q=0;nbr.fill(0);deg.fill(0);
        assert(n>=2&&n<=MAXN&&int(line[0])-63==n);
        assert(line.size()==size_t(1+(n*(n-1)/2+5)/6));
        int b=0;
        for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++) {
            int c=int(line[1+b/6])-63;assert(c>=0&&c<64);
            if(c&(1<<(5-b%6))) {nbr[i]|=1u<<j;nbr[j]|=1u<<i;deg[i]++;deg[j]++;q+=2;}
        }
        unsigned seen=1,front=1;
        while(front){unsigned next=0;while(front){int i=__builtin_ctz(front);front&=front-1;next|=nbr[i];}front=next&~seen;seen|=front;}
        assert(seen==(1u<<n)-1);
    }
    array<int,MAXN> dist(int a) const {
        array<int,MAXN> d{};d.fill(-1);d[a]=0;
        unsigned front=1u<<a,seen=front;
        for(int k=1;front;k++) {
            unsigned next=0;while(front){int i=__builtin_ctz(front);front&=front-1;next|=nbr[i];}
            front=next&~seen;seen|=front;unsigned bits=front;
            while(bits){int j=__builtin_ctz(bits);bits&=bits-1;d[j]=k;}
        }
        return d;
    }
};
// Fraction-free Gauss-Jordan on [grounded Laplacian | I]. SPD gives
// positive leading principal pivots. Check final [det(A) I | adj(A)].
// Every intermediate entry is checked against LIM=10^12, so products
// and differences in elimination are <2*10^24, well within int128.
// Final comparisons also fit: q<=90, |phi numerator|<=2*LIM,
// and all cross-products are bounded by 10^33.
struct Inverse {
    I det=0;
    I adj[MAXN][MAXN]{};
    void calc(const Graph&g) {
        int m=g.n-1;I B[MAXN][2*MAXN]{};
        for(int i=0;i<m;i++)for(int j=0;j<m;j++)B[i][j]=(i==j?g.deg[i]:-int((g.nbr[i]>>j)&1));
        for(int i=0;i<m;i++)B[i][m+i]=1;
        I prev=1;
        for(int k=0;k<m;k++) {
            I p=B[k][k];assert(p>0&&p<=LIM);
            for(int i=0;i<m;i++)if(i!=k){I c=B[i][k];
                for(int j=0;j<2*m;j++)if(j!=k){I v=p*B[i][j]-c*B[k][j];assert(v%prev==0);B[i][j]=v/prev;assert(-LIM<=B[i][j]&&B[i][j]<=LIM);}
                B[i][k]=0;
            }
            prev=p;
        }
        det=prev;
        for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)adj[i][j]=0;
        for(int i=0;i<m;i++)for(int j=0;j<m;j++){assert(B[i][j]==(i==j?det:0));adj[i][j]=B[i][m+j];}
        // Independently verify the exact inverse and symmetry.
        for(int i=0;i<m;i++)for(int j=0;j<m;j++){
            I s=I(g.deg[i])*adj[i][j];unsigned bits=g.nbr[i]&((1u<<m)-1);
            while(bits){int k=__builtin_ctz(bits);bits&=bits-1;s-=adj[k][j];}
            assert(s==(i==j?det:0));assert(adj[i][j]==adj[j][i]);
        }
    }
    I rnum(int a,int b)const{return adj[a][a]+adj[b][b]-2*adj[a][b];}
};
int main(int argc,char**argv){
    assert(argc>=2);int n=atoi(argv[1]);assert(n>=2&&n<=MAXN);
    U expected=argc>=3?stoull(argv[2]):0;
    I Lnum=I(n)*n*(n-2)*(n-2),Lden=6*(n-1);
    U graphs=0,pairs=0,dist_safe=0,res_safe=0,exact=0,inversions=0,ties=0;
    string line;Graph g;Inverse inv;
    while(getline(cin,line)){
        if(line.empty()||line.rfind(">>",0)==0)continue;
        g.parse(line,n);graphs++;pairs+=n*(n-1)/2;
        int safe=0;while(safe<n&&I(g.q)*(safe+1)*(safe+1)*Lden<4*Lnum)safe++;
        array<pair<int,int>,45> todo{};int count=0;
        for(int a=0;a<n;a++){
            array<int,MAXN>d{};bool computed=false;
            for(int b=a+1;b<n;b++){
                int dab=0;
                if(g.nbr[a]&(1u<<b))dab=1;
                else if(g.nbr[a]&g.nbr[b])dab=2;
                else if(safe>=n-1){dist_safe++;continue;}
                else {if(!computed){d=g.dist(a);computed=true;}dab=d[b];}
                assert(dab>0);
                if(dab<=safe){dist_safe++;continue;}
                todo[count++]={a,b};
            }
        }
        if(!count)continue;
        inv.calc(g);inversions++;
        array<I,MAXN> u{},f{};I h=0;
        for(int i=0;i<n;i++)for(int j=0;j<n;j++)u[i]+=inv.adj[i][j]*g.deg[j];
        for(int i=0;i<n;i++)h+=I(g.deg[i])*u[i];
        for(int i=0;i<n;i++){f[i]=I(g.q)*g.q*inv.adj[i][i]-2*I(g.q)*u[i]+h;assert(f[i]>=0);}
        I den=I(g.q)*g.q*inv.det*inv.det;
        for(int idx=0;idx<count;idx++){
            auto [a,b]=todo[idx];
            I r=inv.rnum(a,b);assert(r>0);
            if(I(g.q)*r*r*Lden<4*Lnum*inv.det*inv.det){res_safe++;continue;}
            exact++;I s1=0,s2=0;
            for(int i=0;i<n;i++){I phi=inv.adj[i][a]-inv.adj[i][b];s1+=I(g.deg[i])*phi;s2+=I(g.deg[i])*phi*phi;}
            I num=(f[a]+f[b])*inv.det-I(g.q)*(I(g.q)*s2-s1*s1);
            I cmp=num*Lden+Lnum*den;
            if(cmp<0){cerr<<"COUNTEREXAMPLE n="<<n<<" graph6="<<line<<" pair="<<a<<","<<b<<"\n";return 2;}
            if(cmp==0){ties++;assert(g.q==2*(n-1)&&g.deg[a]==1&&g.deg[b]==1);for(int i=0;i<n;i++)assert(g.deg[i]<=2);}
        }
    }
    assert(graphs>0);if(expected)assert(graphs==expected);
    assert(dist_safe+res_safe+exact==pairs);assert(ties==1);
    cout<<"PASS n="<<n<<" connected graphs="<<graphs<<" pairs="<<pairs<<" distance-safe="<<dist_safe<<" resistance-safe="<<res_safe<<" exact="<<exact<<" inversions="<<inversions<<" unique path tie="<<ties<<"\n";
}
