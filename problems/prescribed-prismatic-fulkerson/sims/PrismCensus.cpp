// Reproduce with: g++ -O3 -std=c++17 PrismCensus.cpp -o prism && ./prism
// Exhaustive up to dihedral relabeling; repeated representatives are intentional.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using Mask = uint32_t;
static int n, path[16];
static Mask all, red[16], allowed[16];
static vector<pair<int,int>> blue;
static vector<Mask> sets, byVertex[16], witness;
static vector<uint64_t> seen;
static vector<bool> ok, firstOK;
static uint64_t stamp, cases, nodes, failures;
static int count(Mask m) { return __builtin_popcount(m); }
static int low(Mask m) { assert(m); return __builtin_ctz(m); }
static int dist(int a,int b) { int x=abs(a-b); return min(x,n-x); }

static bool firstValid(Mask m) {
    if (!m || !(count(m)&1)) return false;
    int f=low(m), p=f; m &= m-1;
    while (m) { int j=low(m); if (!((j-p)&1)) return false; p=j; m &= m-1; }
    return (n+f-p)&1;
}
static bool secondValid(Mask m) {
    int f=-1,p=-1;
    for (int j=0;j<n;++j) if (m&(1u<<path[j])) {
        if (f<0) f=j; else if (!((j-p)&1)) return false;
        p=j;
    }
    return f>=0 && ((n+f-p)&1);
}
static bool commonValid(Mask m) {
    if (!firstOK[m]) return false;
    if (seen[m]!=stamp) { seen[m]=stamp; ok[m]=secondValid(m); }
    return ok[m];
}
// Exact cover: the least uncovered label belongs to exactly one remaining part.
static bool cover(Mask rem,int k) {
    if (!k) return !rem;
    int nr=count(rem);
    if (nr<k || ((nr-k)&1)) return false;
    if (k==1) {
        if (!commonValid(rem)) return false;
        witness.push_back(rem); return true;
    }
    int v=low(rem);
    for (Mask s:byVertex[v])
        if (count(s)<=nr-k+1 && (s&rem)==s && commonValid(s) && cover(rem^s,k-1)) {
            witness.push_back(s); return true;
        }
    return false;
}
// Separate literal incidence/multiplicity validation of the recovered matchings.
static bool literalCheck() {
    if (witness.size()!=5) return false;
    Mask used=0; for (Mask s:witness) { if (!s || (used&s)) return false; used|=s; }
    if (used!=all) return false;
    for (int side=0;side<2;++side) {
        int load[16]={};
        for (Mask s:witness) {
            bool spoke[16]={}; int start=-1;
            for (int j=0;j<n;++j) { spoke[j]=(s>>(side?path[j]:j))&1; if (spoke[j]) start=j; }
            if (start<0) return false;
            bool e[16]={}; int d=0;
            for (int t=0;t<n;++t) {
                int j=(start+t)%n;
                if (spoke[j]) d=0; else ++d;
                e[j]=d&1;
            }
            for (int j=0;j<n;++j) {
                if (int(spoke[j])+int(e[j])+int(e[(j+n-1)%n])!=1) return false;
                load[j]+=e[j];
            }
        }
        for (int j=0;j<n;++j) if (load[j]!=2) return false;
    }
    return true; // adding prescribed M gives each spoke total multiplicity two
}
// Two disjoint blue edges are incompatible exactly when their endpoints admit
// a red pairing, forming an alternating square (red/blue are edge-disjoint).
static bool compatible(int a,int b) {
    for (auto [c,d]:blue) {
        if (a==c || a==d || b==c || b==d) continue;
        if (((red[a]>>c&1)&&(red[b]>>d&1)) || ((red[a]>>d&1)&&(red[b]>>c&1))) return false;
    }
    return true;
}
static void check() {
    ++cases; ++stamp; witness.clear();
    if (!cover(all,5) || !literalCheck()) {
        ++failures; cerr<<"FAIL n="<<n<<" order=";
        for (int j=0;j<n;++j) cerr<<path[j]<<",";
        cerr<<"\n"; exit(1);
    }
}
static void rec(int depth,Mask used,int minDist) {
    ++nodes; int a=path[depth-1];
    if (depth==n) { if (dist(a,0)>=minDist && compatible(a,0)) check(); return; }
    Mask cand=allowed[a]&~used;
    while (cand) {
        int b=low(cand); cand&=cand-1;
        if (!compatible(a,b)) continue;
        path[depth]=b; blue.emplace_back(a,b);
        rec(depth+1,used|(1u<<b),minDist); blue.pop_back();
    }
}
int main() {
    for (n=7;n<=15;n+=2) {
        all=(1u<<n)-1; cases=nodes=stamp=failures=0; sets.clear();
        for (int i=0;i<n;++i) red[i]=(1u<<((i+1)%n))|(1u<<((i+n-1)%n));
        seen.assign(all+1,0); ok.assign(all+1,false); firstOK.assign(all+1,false);
        for (int i=0;i<n;++i) byVertex[i].clear();
        // Parts of size n-4 would have four singleton complements giving a
        // common two-edge pairing; these are excluded in this census.
        for (Mask s=1;s<=all;++s) if (count(s)<=n-6 && firstValid(s)) {
            sets.push_back(s); firstOK[s]=true;
        }
        sort(sets.begin(),sets.end(),[](Mask a,Mask b){
            return count(a)!=count(b)?count(a)>count(b):a<b;
        });
        for (Mask s:sets) for (Mask t=s;t;t&=t-1) byVertex[low(t)].push_back(s);
        // Rotate/reflect the first cycle and orient the second cycle so a
        // shortest blue edge (red cyclic distance d) becomes 0,d.
        for (int d=2;d<=n/2;++d) {
            for (int i=0;i<n;++i) {
                allowed[i]=0; for (int j=0;j<n;++j) if (dist(i,j)>=d) allowed[i]|=1u<<j;
            }
            path[0]=0; path[1]=d; blue={{0,d}}; rec(2,1u|(1u<<d),d);
        }
        cout<<"n="<<n<<" square-free edge-disjoint representatives (duplicates permitted)="
            <<cases<<" nodes="<<nodes<<" fail="<<failures<<endl;
    }
}
