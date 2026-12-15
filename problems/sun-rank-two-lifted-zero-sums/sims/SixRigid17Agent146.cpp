// Exact affine-normalized census for three copies of each residue type.
// C++17, no libraries beyond the standard library.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int P=17, N=P*P, K=6, CAP=3, TARGET=13;
int inv[P], diff[N][N];
int mod(int x){ x%=P; return x<0?x+P:x; }
struct Row { array<int,TARGET+2> a{}; };
struct System {
    int n; array<Row,TARGET> piv{}; array<bool,TARGET> used{};
    explicit System(int n):n(n){}
    bool insert(Row r){
        for(int i=0;i<n;++i) if(r.a[i]){
            int k=r.a[i];
            if(used[i]){
                for(int j=i;j<n+2;++j) r.a[j]=mod(r.a[j]-k*piv[i].a[j]);
            }else{
                for(int j=i;j<n+2;++j) r.a[j]=mod(r.a[j]*inv[k]);
                piv[i]=r; used[i]=true; return true;
            }
        }
        return r.a[n]==0 && r.a[n+1]==0;
    }
};
struct Reference {
    bool used=false; array<unsigned char,TARGET> counts{}; int sx=0,sy=0;
};
struct Feasible {
    const vector<int>& X; int n; System system;
    array<Reference,N> ref{}; array<unsigned char,TARGET> counts{};
    explicit Feasible(const vector<int>& X):X(X),n(int(X.size())),system(n-3){}
    bool visit(int i,int rem,int sx,int sy){
        if(i==n){
            if(rem) return true;
            int key=(sx%P)*P+sy%P; auto& a=ref[key];
            if(!a.used){a.used=true;a.counts=counts;a.sx=sx;a.sy=sy;return true;}
            Row r;
            for(int j=3;j<n;++j) r.a[j-3]=mod(int(counts[j])-a.counts[j]);
            r.a[n-3]=mod((a.sx-sx)/P);r.a[n-2]=mod((a.sy-sy)/P);
            return system.insert(r);
        }
        int lo=max(0,rem-CAP*(n-i-1)), hi=min(CAP,rem);
        for(int c=lo;c<=hi;++c){
            counts[i]=c;
            if(!visit(i+1,rem-c,sx+c*(X[i]/P),sy+c*(X[i]%P))) return false;
        }
        return true;
    }
    bool check(){if(n<4||n>TARGET)return false;return visit(0,K,0,0);}
};
// X = [0,(0,1),(1,0), sorted extras]. Only use canonicality on a prefix,
// never to remove a potential later vertex from the candidate list.
bool canonical(const vector<int>& X){
    int n=int(X.size()); if(n<4) return true;
    vector<int> v; v.reserve(n-3);
    for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(j!=i)
    for(int k=0;k<n;++k)if(k!=i&&k!=j){
        int a=X[i], b=diff[X[j]][a], c=diff[X[k]][a];
        int det=mod((c/P)*(b%P)-(b/P)*(c%P));if(!det)continue;
        int z=inv[det]; v.clear();
        for(int l=0;l<n;++l)if(l!=i&&l!=j&&l!=k){
            int d=diff[X[l]][a];
            int px=mod(z*((d/P)*(b%P)-(b/P)*(d%P)));
            int py=mod(z*((c/P)*(d%P)-(d/P)*(c%P)));
            int t=px*P+py;if(t<X[3])return false;v.push_back(t);
        }
        sort(v.begin(),v.end());
        if(lexicographical_compare(v.begin(),v.end(),X.begin()+3,X.end()))return false;
    }
    return true;
}
array<uint64_t,TARGET+1> nodes{},tests{},rejected{},noncanonical{};
bool search(vector<int>& X,const vector<int>& C){
    int n=int(X.size());++nodes[n];if(n==TARGET)return true;
    vector<int> F;
    for(int v:C){
        X.push_back(v);++tests[n+1];
        if(Feasible(X).check())F.push_back(v);else ++rejected[n+1];
        X.pop_back();
    }
    for(int i=0;i<int(F.size());++i){
        if(n+int(F.size())-i<TARGET)break;
        X.push_back(F[i]);
        if(canonical(X)){
            vector<int> next(F.begin()+i+1,F.end());
            if(search(X,next))return true;
        }else ++noncanonical[n+1];
        X.pop_back();
    }
    return false;
}
// Sharpness: explicit integer lifts, tested without any Gaussian elimination.
constexpr int wx[]={0,0,1,0,0,1,1,2,2,2,-1,-1};
constexpr int wy[]={0,1,0,2,3,1,2,0,1,2,2,3};
struct Witness {
    array<bool,N> seen{};array<int,N> sx{},sy{};uint64_t total=0;int distinct=0;
    bool visit(int i,int rem,int x,int y){
        if(i==12){if(rem)return true;++total;int r=mod(x)*P+mod(y);
            if(seen[r])return sx[r]==x&&sy[r]==y;
            seen[r]=true;sx[r]=x;sy[r]=y;++distinct;return true;
        }
        for(int c=max(0,rem-CAP*(11-i));c<=min(CAP,rem);++c)
            if(!visit(i+1,rem-c,x+c*wx[i],y+c*wy[i]))return false;
        return true;
    }
};
int main(){
    for(int a=1;a<P;++a)for(int b=1;b<P;++b)if(a*b%P==1)inv[a]=b;
    for(int a=0;a<N;++a)for(int b=0;b<N;++b)diff[a][b]=mod(a/P-b/P)*P+mod(a%P-b%P);
    // The collinear TARGET case is ruled out analytically in the manuscript.
    vector<int> X{0,1,P},C;for(int v=2;v<N;++v)if(v!=P)C.push_back(v);
    if(search(X,C)){puts("FAIL: feasible normalized target");for(int a:X)printf("%d,%d ",a/P,a%P);puts("");return 1;}
    uint64_t sn=0,st=0,sr=0;
    for(int i=3;i<=TARGET;++i){
        printf("n=%d nodes=%llu tested=%llu inconsistent=%llu noncanonical=%llu\n",i,
            (unsigned long long)nodes[i],(unsigned long long)tests[i],
            (unsigned long long)rejected[i],(unsigned long long)noncanonical[i]);
        sn+=nodes[i];st+=tests[i];sr+=rejected[i];
    }
    printf("TOTAL nodes=%llu tested=%llu inconsistent=%llu\n",(unsigned long long)sn,(unsigned long long)st,(unsigned long long)sr);
    const uint64_t expected[]={12,78,364,1353,4224,11440};
    const int images[]={12,37,76,123,176,235};
    for(int k=1;k<=K;++k){Witness w;if(!w.visit(0,k,0,0)||w.total!=expected[k-1]||w.distinct!=images[k-1])return 2;
        printf("witness k=%d selections=%llu images=%d\n",k,(unsigned long long)w.total,w.distinct);}
    if(sn!=3578||st!=193099||sr!=173707)return 3;
    puts("PASS: sharp maximum 12 for equal-cardinality six-rigid triple supports over F_17^2");
}
