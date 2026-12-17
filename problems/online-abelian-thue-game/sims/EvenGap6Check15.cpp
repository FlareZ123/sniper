// Independent corroboration only: rule out nine blocked colors at cap six.
// Completeness uses the equality conditions of the analytic proof: both
// extrema have half-length six, with three simple exclusive letters, all
// other exclusive letters double, and shared colors simple.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Word = vector<int>;
using Packed = uint64_t;
constexpr int p = 6, q = 9;
int s, e, r;

// Four-bit digits are exact: every multiplicity in a candidate union is
// <=4. Even the half-word count differences cannot create a false unit
// difference: reduce mod 16 successively, using absolute digits < 16.
Packed unit(int c) { return 1ULL << (4*c); }
vector<Packed> prefix(const Word& w) {
    vector<Packed> a(w.size()+1);
    for (size_t i=0;i<w.size();++i) a[i+1]=a[i]+unit(w[i]);
    return a;
}
bool safe(const Word& w) {
    auto a=prefix(w); int n=w.size();
    for (int h=1;h<=p && 2*h<=n;++h)
        for (int i=0;i+2*h<=n;++i)
            if (a[i+h]-a[i]==a[i+2*h]-a[i+h]) return false;
    return true;
}
int blocked(const Word& w,int g) {
    auto a=prefix(w); int n=w.size(),mask=0;
    for (int h=1;h<=p;++h) {
        // l original letters before insertion in a length-2h witness.
        for (int l=max(0,2*h-1-(n-g));l<=min(2*h-1,g);++l) {
            int i=g-l,j=i+2*h-1;
            Packed d=l<h ? (a[j]-a[i+h-1])-(a[i+h-1]-a[i])
                         : (a[i+h]-a[i])-(a[j]-a[i+h]);
            // Exactly one color is required to balance the two halves.
            for (int c=0;c<q;++c) if (d==unit(c)) mask|=1<<c;
        }
    }
    return mask;
}
struct Near { Word l,rr; int tail; };
// In each left-oriented extremum the insertion color is r, two other
// simple exclusives are r+1,r+2, repeated exclusives are 0,...,r-1,
// common colors are e,...,e+s-1. Renaming is allowed within each class.
bool canonical(const Word& u) {
    int nr=0,ns=r+1,nc=e;
    for (int x:u) {
        if (x<r) { if(x>nr) return false; if(x==nr) ++nr; }
        else if (x>r&&x<e) { if(x>ns) return false; if(x==ns) ++ns; }
        else if (x>=e) { if(x>nc) return false; if(x==nc) ++nc; }
    }
    return true;
}
vector<Near> build() {
    Word u;
    for(int i=0;i<e+s;++i) {u.push_back(i); if(i<r) u.push_back(i);}
    assert(int(u.size())==p);
    vector<Near> a; uint64_t uc=0,vc=0,pc=0;
    do {
        if(!canonical(u)||!safe(u)) continue;
        ++uc; Word v=u; sort(v.begin(),v.end());
        do {
            int t=find(v.begin(),v.end(),r)-v.begin();
            bool last=true; for(int i=t+1;i<p;++i) if(v[i]<e) last=false;
            if(!last) continue;
            ++vc; Word l=u,rr(v.begin()+t+1,v.end());
            l.insert(l.end(),v.begin(),v.begin()+t);
            // Every exclusive blocked color must have singleton parity on
            // some suffix of the maximal left reach. This is necessary,
            // not used as sufficient for a square witness.
            int parity=0,seen=0;
            for(int i=int(l.size())-1;i>=0;--i) if(l[i]<e) {
                parity^=1<<l[i];
                if(parity&&!(parity&(parity-1))) seen|=parity;
            }
            if(seen!=(1<<e)-1) continue;
            ++pc; Word w=l; w.insert(w.end(),rr.begin(),rr.end());
            if(!safe(w)) continue;
            int tail=0; for(int i=int(l.size())-1;i>=0&&l[i]>=e;--i) ++tail;
            a.push_back({move(l),move(rr),tail});
        } while(next_permutation(v.begin(),v.end()));
    } while(next_permutation(u.begin(),u.end()));
    cout<<"s="<<s<<" e="<<e<<" r="<<r<<" U="<<uc<<" V="<<vc
        <<" parity="<<pc<<" nears="<<a.size()<<endl;
    return a;
}
int main() {
    for(s=1;s<=3;s+=2) {
        r=(p-3-s)/2; e=r+3;
        auto a=build(); vector<Word> perms; Word z(s); iota(z.begin(),z.end(),0);
        do {perms.push_back(z);} while(next_permutation(z.begin(),z.end()));
        uint64_t pairs=0,compatible=0,valid=0; int maxblock=0;
        for(const auto&A:a) for(const auto&B:a) {
            // B is represented reversed. Its right reach in this
            // representation becomes the left overlap of the actual B.
            if(int(A.rr.size())>B.tail||int(B.rr.size())>A.tail) continue;
            ++pairs;
            for(const auto&perm:perms) {
                auto am=[&](int c){return c<e?c:2*e+c-e;};
                auto bm=[&](int c){return c<e?e+c:2*e+perm[c-e];};
                bool ok=true;
                for(size_t i=0;i<A.rr.size();++i)
                    if(am(A.rr[i])!=bm(B.l[B.l.size()-1-i])) {ok=false;break;}
                if(!ok) continue;
                for(size_t i=0;i<B.rr.size();++i)
                    if(bm(B.rr[i])!=am(A.l[A.l.size()-1-i])) {ok=false;break;}
                if(!ok) continue;
                ++compatible; Word w;
                for(int c:A.l) w.push_back(am(c));
                for(auto it=B.l.rbegin();it!=B.l.rend();++it) w.push_back(bm(*it));
                if(!safe(w)) continue;
                ++valid; int mask=blocked(w,A.l.size());
                maxblock=max(maxblock,__builtin_popcount(unsigned(mask)));
                assert(mask!=((1<<q)-1));
            }
        }
        cout<<"pairs="<<pairs<<" compatible="<<compatible<<" valid="<<valid
            <<" maxblock="<<maxblock<<endl;
        assert(maxblock==8);
        if(s==1) assert(a.size()==303&&pairs==72006&&compatible==72006&&valid==66963);
        else assert(a.size()==2995&&pairs==4557909&&compatible==17625362&&valid==15349474);
    }
    cout<<"PASS cap six, no nine-color saturation"<<endl;
}
