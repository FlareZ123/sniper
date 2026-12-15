#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>

using namespace std;

struct Form { int p, q; };
struct Pairing { int i, j; };
struct Key {
    array<long long, 5> a{};
    bool operator<(const Key& other) const { return a < other.a; }
};

static Key form_remainder(int p, int q, int c) {
    // In Q[s,r]/(s^2 - 5r^2 - c), write
    // F(ps+qr) = C0 + C2*r^2 + C4*r^4 + s*(S1*r + S3*r^3),
    // where F(x)=x^4-10x^2+9.
    const long long alpha = 5LL*p*p + 1LL*q*q;
    const long long beta = 1LL*c*p*p;
    const long long gamma = 2LL*p*q;
    Key k;
    k.a = {
        beta*beta - 10*beta + 9,
        2*alpha*beta + 1LL*c*gamma*gamma - 10*alpha,
        alpha*alpha + 5*gamma*gamma,
        gamma*(2*beta - 10),
        2*alpha*gamma
    };
    return k;
}

static Key add_keys(const Key& x, const Key& y) {
    Key z;
    for (int i=0;i<5;i++) z.a[i]=x.a[i]+y.a[i];
    return z;
}

static __int128 B(long long n) {
    return (__int128)(n+1)*(n+2)*(n+3)*(n+4)/24;
}
static string i128str(__int128 x) {
    if (x==0) return "0";
    bool neg=x<0; if(neg)x=-x;
    string s;
    while(x){s.push_back(char('0'+x%10));x/=10;}
    if(neg)s.push_back('-');
    reverse(s.begin(),s.end());
    return s;
}

static bool square_ll(long long n, long long& s) {
    if(n<0)return false;
    s=(long long)sqrt((long double)n);
    while((__int128)s*s<n)++s;
    while((__int128)s*s>n)--s;
    return (__int128)s*s==n;
}

static bool pell_base(int c, long long& s, long long& r) {
    for(long long rr=1;rr<=100000;rr++){
        long long ss;
        if(square_ll(5*rr*rr+c,ss) && ss>0){s=ss;r=rr;return true;}
    }
    return false;
}

static void pell_step(long long& s, long long& r) {
    __int128 ns=(__int128)9*s+20*r;
    __int128 nr=(__int128)4*s+9*r;
    if(ns>LLONG_MAX || nr>LLONG_MAX){s=0;r=0;return;}
    s=(long long)ns;r=(long long)nr;
}

static bool evaluate_group(int c, const vector<Form>& forms,
                           const vector<Pairing>& group,
                           long long s0, long long r0,
                           int& iter_out, vector<pair<long long,long long>>& pairs_out,
                           __int128& D_out, long long& h_out) {
    long long s=s0,r=r0;
    for(int it=0;it<12;it++){
        vector<pair<long long,long long>> pairs;
        bool good=true;
        __int128 D=-1;
        long long lo=0,hi=LLONG_MAX;
        set<pair<long long,long long>> distinct;
        for(auto ij:group){
            const auto A=forms[ij.i], Bf=forms[ij.j];
            __int128 xx=(__int128)A.p*s+(__int128)A.q*r;
            __int128 yy=(__int128)Bf.p*s+(__int128)Bf.q*r;
            if(xx<5 || yy<5 || xx>LLONG_MAX || yy>LLONG_MAX){good=false;break;}
            long long x=(long long)xx,y=(long long)yy;
            if((x&1)==0 || (y&1)==0){good=false;break;}
            long long a=(x-5)/2,b=(y-5)/2;
            if(a>b)swap(a,b);
            if(a<0){good=false;break;}
            __int128 Di=B(a)+B(b);
            if(D<0)D=Di;
            if(Di!=D){good=false;break;}
            pairs.push_back({a,b});
            distinct.insert({a,b});
            lo=max(lo,a+b+2);
            hi=min(hi,100*a);
        }
        if(good && distinct.size()>=3 && lo<=hi){
            iter_out=it;pairs_out.assign(distinct.begin(),distinct.end());
            D_out=D;h_out=lo;return true;
        }
        pell_step(s,r);
        if(s==0)return false;
    }
    return false;
}

int main(int argc,char**argv){
    int P=10, C=50;
    if(argc>1)P=stoi(argv[1]);
    if(argc>2)C=stoi(argv[2]);
    long long total_conics=0,total_groups=0;
    bool found=false;
    for(int c=-C;c<=C;c++){
        if(c==0)continue;
        long long s0,r0;
        if(!pell_base(c,s0,r0))continue;
        // Canonicalize linear forms up to sign, and keep only those
        // whose value is odd on this Pell orbit.
        vector<Form> forms;
        set<pair<int,int>> seen;
        for(int p=-P;p<=P;p++)for(int q=-P;q<=P;q++){
            if(p==0&&q==0)continue;
            long double val=(long double)p*sqrtl(5.0L)+q;
            if(val<0){p==p; /* sign handled below */}
            int pp=p,qq=q;
            if(val<0){pp=-p;qq=-q;}
            if(!seen.insert({pp,qq}).second)continue;
            __int128 v=(__int128)pp*s0+(__int128)qq*r0;
            if((v&1)==0)continue;
            forms.push_back({pp,qq});
        }
        if(forms.size()<3)continue;
        total_conics++;
        map<Key,vector<Pairing>> groups;
        vector<Key> rems;rems.reserve(forms.size());
        for(auto f:forms)rems.push_back(form_remainder(f.p,f.q,c));
        for(int i=0;i<(int)forms.size();i++){
            for(int j=i;j<(int)forms.size();j++){
                Key key=add_keys(rems[i],rems[j]);
                groups[key].push_back({i,j});
            }
        }
        for(auto& kv:groups){
            if(kv.second.size()<3)continue;
            total_groups++;
            int it;vector<pair<long long,long long>> pairs;__int128 D;long long h;
            if(evaluate_group(c,forms,kv.second,s0,r0,it,pairs,D,h)){
                found=true;
                cout<<"TRIPLE_FAMILY norm="<<c<<" Pell_seed=("<<s0<<","<<r0<<")"
                    <<" iterate="<<it<<" D="<<i128str(D)<<" h="<<h<<"\n";
                for(auto p:pairs)cout<<"  ("<<p.first<<","<<p.second<<")\n";
                for(auto ij:kv.second){
                    auto f1=forms[ij.i],f2=forms[ij.j];
                    cout<<"  forms ("<<f1.p<<","<<f1.q<<") + ("<<f2.p<<","<<f2.q<<")\n";
                }
            }
        }
    }
    cout<<"SUMMARY conics="<<total_conics<<" groups_size_ge_3="<<total_groups
        <<" triple_families="<<(found?1:0)<<" P="<<P<<" C="<<C<<"\n";
    return 0;
}
