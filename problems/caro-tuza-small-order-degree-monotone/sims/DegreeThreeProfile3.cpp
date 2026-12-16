// Exact finite remainder for the R=0, maximum deletion degree three frontier.
// C++17, no external libraries. All calculations use exact bounded integers.
// Run: g++ -O3 -std=c++17 -Wall -Wextra DegreeThreeProfile3.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

struct Profile { array<int,4> count; int loss; };
long long F(int r, int n) {
    int t0=r*(r+1)/2;
    assert(r>=1 && n>=t0);
    int q=(n-t0)/r, t=(n-t0)%r;
    long long value=0;
    for(int i=1;i<=r;++i) {
        int b=q+i+(i>r-t);
        value+=1LL*b*b;
    }
    return value;
}
int L(int r) { return (3*r*r-9*r)/2-2; }
long long minSq(int n,int p) {
    if(p==0) return n==0 ? 0 : 1000000000;
    int q=n/p,t=n%p;
    return 1LL*(p-t)*q*q+1LL*t*(q+1)*(q+1);
}
// Monotonic for n>4r. If positive, the analytic fewer-part comparison
// excludes every configuration with at least one omitted part.
long long tail(int r,int n) {return 2LL*n*n-16LL*r*n-1LL*r*r*r*r-8LL*r*r;}

// Enumerate all multisets of k small part sizes in [1,4]. The big-part
// lower bound is F_s(n-A)-4 for s>=6, or F_s(n-A)-1 for s<=5.
void screenSmall(int r,int n,int s,int k,int lo,int A,int sq,bool &unresolved,uint64_t &checks) {
    if(k==0) {
        int m=n-A;
        if(m<5*s) return; // impossible for s parts of size >=5
        assert(m>=s*(s+1)/2);
        if(s>=6) assert(m>L(s));
        ++checks;
        int margin=s>=6?4:1;
        if(F(s,m)-margin+sq<=F(r,n)-2) unresolved=true;
        return;
    }
    for(int a=lo;a<=4;++a) screenSmall(r,n,s,k-1,a,A+a,sq+a*a,unresolved,checks);
}

struct Search {
    int n,r,p,budget;
    long long base;
    vector<int> a,chosen;
    vector<vector<Profile>> prof;
    // M[b]: number of prior vertices with deficiency b.
    // cap[b]: minimum of d-(M[b]-count) among their nonempty classes.
    vector<int> M,cap;
    uint64_t sizeNodes=0,sizeLeaves=0,profileNodes=0,compatible=0,parity=0,balance=0;
    bool found=false;
    Search(int N,int R):n(N),r(R),base(F(R,N)-2),prof(N+1),M(N+4,0),cap(N+4,3) {
        for(int a=1;a<=N;++a) {
            int rem=static_cast<int>(base-a*a);
            if(rem<0) continue;
            for(int c3=0;c3<=a && 3*c3<=rem;++c3)
                for(int c2=0;c2+c3<=a && 2*c2+3*c3<=rem;++c2)
                    for(int c1=0;c1+c2+c3<=a && c1+2*c2+3*c3<=rem;++c1)
                        prof[a].push_back({{a-c1-c2-c3,c1,c2,c3},c1+2*c2+3*c3});
            sort(prof[a].begin(),prof[a].end(),[](const Profile&u,const Profile&v){
                return u.loss==v.loss ? u.count<v.count : u.loss<v.loss;
            });
        }
    }
    bool ok(int sz,const Profile& x) const {
        for(int d=0;d<4;++d) {
            int b=sz+d,c=x.count[d];
            if(c && (M[b]>d || (M[b]>0 && c>cap[b]))) return false;
        }
        return true;
    }
    void profile(int i,int rem,int last) {
        ++profileNodes;
        if(found) return;
        if(i==p) {
            ++compatible;
            int D=budget-rem;
            if(D%2) return; // each deleted cross edge contributes two
            ++parity;
            // Every equal-deficiency cross pair is a forced deletion.
            // Remove them, then the remaining deletion incidence of each
            // part cannot exceed that of all the other parts combined.
            int tot=0,mx=0;
            for(int j=0;j<p;++j) {
                int sz=a[j];
                const auto& x=prof[sz][chosen[j]];
                int R=0;
                for(int d=0;d<4;++d) if(x.count[d]) {
                    int slack=d-(M[sz+d]-x.count[d]);
                    assert(slack>=0);
                    R+=x.count[d]*slack;
                }
                tot+=R; mx=max(mx,R);
            }
            if(tot%2 || 2*mx>tot) return;
            ++balance;
            cout<<"CANDIDATE r="<<r<<" n="<<n<<" p="<<p<<" loss="<<D<<" C="<<(base-budget+D)<<" F="<<base+2<<" profiles ";
            for(int j=0;j<p;++j) {
                const auto& x=prof[a[j]][chosen[j]];
                cout<<a[j]<<":";
                for(int d=0;d<4;++d) cout<<x.count[d]<<",";
                cout<<" ";
            }
            cout<<"\n";
            found=true;
            return;
        }
        int sz=a[i];
        // Parts of equal size are interchangeable; order their profiles.
        int start=i && a[i-1]==sz ? last : 0;
        const auto& xs=prof[sz];
        for(int k=start;k<(int)xs.size();++k) {
            const auto& x=xs[k];
            if(x.loss>rem) break;
            if(!ok(sz,x)) continue;
            array<int,4> oldcap;
            for(int d=0;d<4;++d) {
                int b=sz+d,c=x.count[d];
                oldcap[d]=cap[b];
                if(c) {
                    int m=M[b];
                    cap[b]=m ? min(cap[b]-c,d-m) : d;
                    M[b]+=c;
                }
            }
            // For each still-unassigned size, take the least loss of an
            // individually compatible profile. Multiplying by its remaining
            // multiplicity is a lower bound, even when future profiles
            // constrain one another. We never assume this bound sufficient.
            int lower=0;
            bool possible=true;
            for(int j=i+1;j<p;++j) {
                if(j>i+1 && a[j]==a[j-1]) continue;
                int cnt=1;
                while(j+cnt<p && a[j+cnt]==a[j]) ++cnt;
                int st=a[j]==sz ? k : 0, cost=-1;
                for(int l=st;l<(int)prof[a[j]].size();++l) {
                    const auto& y=prof[a[j]][l];
                    if(y.loss*cnt>rem-x.loss-lower) break;
                    if(ok(a[j],y)) { cost=y.loss; break; }
                }
                if(cost<0) { possible=false; break; }
                lower+=cnt*cost;
            }
            if(possible && lower<=rem-x.loss) {
                chosen[i]=k;
                profile(i+1,rem-x.loss,k);
            }
            for(int d=0;d<4;++d) {
                M[sz+d]-=x.count[d];
                cap[sz+d]=oldcap[d];
            }
            if(found) return;
        }
    }
    void sizes(int i,int sum,int mx,long long sq) {
        ++sizeNodes;
        if(found) return;
        if(i==p) {
            if(sum) return;
            ++sizeLeaves;
            budget=static_cast<int>(base-sq);
            if(budget<0) return;
            chosen.resize(p);
            profile(0,budget,0);
            return;
        }
        int k=p-i;
        if(sum<k || sum>k*mx || sq+minSq(sum,k)>base) return;
        int lo=(sum+k-1)/k,hi=min(mx,sum-(k-1));
        for(int sz=lo;sz<=hi;++sz) {
            if(sq+1LL*sz*sz+minSq(sum-sz,k-1)>base) continue;
            a[i]=sz;
            sizes(i+1,sum-sz,sz,sq+1LL*sz*sz);
            if(found) return;
        }
    }
    void run() {
        for(p=1;p<=r;++p) {
            if(minSq(n,p)>base) continue;
            a.resize(p);
            sizes(0,n,n,0);
            if(found) break;
        }
        cout<<"r="<<r<<" n="<<n<<" sizeNodes="<<sizeNodes<<" sizeLeaves="<<sizeLeaves
            <<" profileNodes="<<profileNodes<<" compatible="<<compatible<<" parity="<<parity
            <<" balance="<<balance<<" result="<<(found?"candidate":"excluded")<<"\n";
    }
};

int main() {
    uint64_t checks=0,totalNodes=0,totalLeaves=0,totalCompatible=0,totalParity=0;
    int pairs=0;
    for(int r=6;r<=12;++r) {
        int cutoff=L(r)+1;
        while(tail(r,cutoff)<=0) ++cutoff;
        assert(cutoff>4*r);
        for(int n=L(r)+1;n<cutoff;++n) {
            bool unresolved=false;
            for(int s=1;s<r;++s)
                for(int k=1;k<=r-s;++k)
                    screenSmall(r,n,s,k,1,0,0,unresolved,checks);
            if(!unresolved) continue;
            // Exhaust all profiles for this (r,n), not just small-part cases.
            Search S(n,r); S.run();
            if(S.found) return 1;
            ++pairs;
            totalNodes+=S.profileNodes; totalLeaves+=S.sizeLeaves;
            totalCompatible+=S.compatible; totalParity+=S.parity;
        }
        cout<<"screen r="<<r<<" cutoff="<<cutoff<<"\n";
    }
    cout<<"PASS small checks="<<checks<<" residual pairs="<<pairs<<" size leaves="<<totalLeaves
        <<" profile nodes="<<totalNodes<<" compatible leaves="<<totalCompatible
        <<" parity leaves="<<totalParity<<" balanced leaves=0\n";
    return 0;
}
