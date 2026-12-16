// Exact local certificate for full twin-free triangle-free maximum-cut closure, Agent 80.
// g++ -O3 -std=c++17 fidom_maxcut_full80.cpp -o fidom_maxcut_full80 && ./fidom_maxcut_full80
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using U = unsigned;
using I = __int128_t;
constexpr int K=1000, P=301, Q=310;
int pop(U s) { return __builtin_popcount(s); }
std::string str(I x) {
    if (!x) return "0";
    bool neg=x<0; if (neg) x=-x;
    std::string s; while (x) { s.push_back(char('0'+x%10)); x/=10; }
    if (neg) s.push_back('-');
    std::reverse(s.begin(),s.end()); return s;
}
struct Census {
    int roots, kind, nb, exponent, n=0, matched=0, ns=0;
    int sz[4]{}, br[4][3]{}, slotB[10]{}, slotJ[10]{}, cnt[10]{};
    U adj[10]{}, mm=0;
    I ps[11]{}, pm[11]{}, pb[11]{}, pk[11]{}, D=0;
    I pass[2]{}, mx[3]{};
    long long patterns=0, checks=0, rejected=0;
    std::vector<std::pair<int,int>> pairs;
    std::vector<std::pair<U,I>> terms[3];
    Census(int r,int k): roots(r),kind(k),nb(r==1?3:4),exponent(r==1?9:10) {
        ps[0]=pm[0]=pb[0]=pk[0]=1;
        for(int i=1;i<=exponent;++i) {
            ps[i]=(K-P)*ps[i-1]; pm[i]=(K-Q)*pm[i-1];
            pb[i]=(K-2*Q)*pb[i-1]; pk[i]=K*pk[i-1];
        }
        D=(I(1)<<nb)*pk[exponent];
        for(int i=0;i<nb;++i) {
            bool paired = roots==1 ? i<kind : (kind>=1 && i==0)||(kind==2 && i==2);
            sz[i]=paired?3:2; matched+=paired;
            for(int j=0;j<sz[i];++j) { slotB[ns]=i; slotJ[ns++]=j; }
        }
        if(roots==1) pass[0]=ps[3-kind]*pm[kind]*(D/pk[3]);
        else {
            I a=I(K-P)*(kind==0?K-P:K-Q), b=I(K-P)*(kind<=1?K-P:K-Q);
            pass[0]=(2*a*pk[2]-a*b)*(D/(2*pk[4]));
            pass[1]=(2*b*pk[2]-a*b)*(D/(2*pk[4]));
        }
    }
    // Numerator of E[product Z_v] at denominator K^exponent.
    I allzero(U s) const {
        int k=pop(s), m=pop(s&mm), b=0;
        for(auto [u,v]:pairs) if((s>>u&1)&&(s>>v&1)) ++b;
        return ps[k-m]*pm[m-2*b]*pb[b]*pk[exponent-k+b];
    }
    // Necessary maximum-cut inequalities for every subset of known vertices.
    bool maxcutOK() const {
        int w[8]{}, N=roots;
        for(int i=0;i<nb;++i) w[i]=N++;
        for(int i=0;i<nb;++i) if(sz[i]==3) w[i+4]=N++;
        int off=N; N+=n;
        U cr[20]{}, sa[20]{}; int cost[20]; std::fill(cost,cost+N,3);
        auto edge=[&](U*g,int a,int b){g[a]|=1u<<b;g[b]|=1u<<a;};
        if(roots==2) {edge(sa,0,1);cost[0]=cost[1]=1;}
        for(int i=0;i<nb;++i) {
            edge(cr,roots==1?0:i/2,w[i]);
            if(sz[i]==3) {edge(sa,w[i],w[i+4]);cost[w[i]]=cost[w[i+4]]=1;}
        }
        for(int j=0;j<n;++j) for(int i=0;i<8;++i)
            if(adj[j]>>i&1) edge(cr,off+j,w[i]);
        for(auto [u,v]:pairs) edge(sa,off+u,off+v);
        for(int j=0;j<n;++j) if(mm>>j&1) cost[off+j]=1;
        static int8_t gain[1<<18]; gain[0]=0;
        assert(N<=18);
        for(U s=1;s<(1u<<N);++s) {
            int v=__builtin_ctz(s); U t=s&(s-1);
            int g=gain[t]-cost[v]+2*pop(cr[v]&t)-2*pop(sa[v]&t);
            if(g>0) return false;
            gain[s]=g;
        }
        return true;
    }
    bool matchedOpp(int r) const {
        int i=2*r, a=sz[i]==2?2:1, b=sz[i+1]==2?2:1;
        for(int j=0;j<a;++j) for(int k=0;k<b;++k)
            if(br[i][j]==br[i+1][k] && (mm>>br[i][j]&1)) return true;
        return false;
    }
    void evaltype() {
        I f[3]{}, sc[3]{}; int nc=roots==1?1:3;
        for(int t=0;t<nc;++t) for(auto [s,w]:terms[t]) f[t]+=w*allzero(s);
        if(roots==1) sc[0]=K*pass[0]+P*D+(K-P)*f[0];
        else {
            sc[0]=K*pass[0]+Q*D+(K-2*Q)*(f[0]-f[2]);
            sc[1]=K*pass[1]+Q*D+(K-2*Q)*(f[1]-f[2]);
            sc[2]=K*(pass[0]+pass[1])+2*Q*D+(K-2*Q)*(f[0]+f[1]-f[2]);
        }
        // Score excess at a root with a matched opposite is paid for by
        // that root's lower unmatched margin after flipping its square.
        if(roots==2) {
            int b0=matchedOpp(0)?826:800, b1=matchedOpp(1)?826:800;
            sc[0]=1000*sc[0]-I(b0)*K*D;
            sc[1]=1000*sc[1]-I(b1)*K*D;
            sc[2]=1000*sc[2]-I(b0+b1)*K*D;
        }
        ++patterns;
        bool improve=false; for(int t=0;t<nc;++t) improve|=sc[t]>mx[t];
        if(!improve) return;
        ++checks; if(!maxcutOK()) {++rejected;return;}
        for(int t=0;t<nc;++t) mx[t]=std::max(mx[t],sc[t]);
    }
    void eval() {
        U paired=0, free=0;
        for(auto [a,b]:pairs) paired|=(1u<<a)|(1u<<b);
        for(int j=0;j<n;++j) if(cnt[j]<=2 && !(paired>>j&1)) free|=1u<<j;
        for(U s=free;;s=(s-1)&free) {mm=s|paired;evaltype();if(!s)break;}
    }
    void genMatching(U used) {
        int v=0; while(v<n && ((used>>v&1)||cnt[v]>=3)) ++v;
        if(v==n) {eval();return;}
        genMatching(used|(1u<<v));
        for(int w=v+1;w<n;++w) if(!(used>>w&1)&&cnt[w]<3&&!(adj[v]&adj[w])) {
            pairs.push_back({v,w});genMatching(used|(1u<<v)|(1u<<w));pairs.pop_back();
        }
    }
    // Expand products of conditional absence polynomials; scaling 2^nb.
    void expand(int i,int mask,int t,U s,I w) {
        while(i<nb && !(mask>>i&1)) ++i;
        if(i==nb) {terms[t].push_back({s,w});return;}
        U a=1u<<br[i][0],b=1u<<br[i][1];
        expand(i+1,mask,t,s,w);
        if(sz[i]==2) expand(i+1,mask,t,s|a|b,-w);
        else {
            U c=1u<<br[i][2];expand(i+1,mask,t,s|a,-w);
            assert(w%2==0);expand(i+1,mask,t,s|a|b|c,w/2);
        }
    }
    void finish(int num) {
        n=num;std::fill(adj,adj+n,0);U primary[10]{};
        for(int i=0;i<nb;++i) {
            int a=sz[i]==2?2:1;
            for(int j=0;j<a;++j) {adj[br[i][j]]|=1u<<i;primary[br[i][j]]|=1u<<i;}
            if(sz[i]==3) for(int j=1;j<3;++j) adj[br[i][j]]|=1u<<(i+4);
        }
        if(roots==1) for(int j=0;j<n;++j) if(primary[j]==7) return;
        for(int i=0;i<nb;++i) for(int j=i+1;j<nb;++j)
            if((roots==1||i/2==j/2)&&sz[i]==2&&sz[j]==2&&br[i][0]==br[j][0]&&br[i][1]==br[j][1]) return;
        // Optional additional no-twins check, used for the pair census.
        if(roots==2) for(int i=0;i<n;++i) if(cnt[i]==3)
            for(int j=i+1;j<n;++j) if(cnt[j]==3&&adj[i]==adj[j]) return;
        for(int t=0;t<(roots==1?1:3);++t) {
            terms[t].clear();int mask=roots==1?7:(t==0?3:t==1?12:15);
            expand(0,mask,t,0,I(1)<<nb);
            I acc[1<<10]{};for(auto [s,w]:terms[t]) acc[s]+=w;
            terms[t].clear();for(U s=0;s<(1u<<n);++s) if(acc[s]) terms[t].push_back({s,acc[s]});
        }
        genMatching(0);
    }
    // Restricted growth labels, with the two slots in each unordered pair sorted.
    void gen(int i,int num) {
        if(i==ns) {finish(num);return;}
        int b=slotB[i],p=slotJ[i];
        for(int v=0;v<=num;++v) {
            if(cnt[v]>=3) continue;
            bool ok=true;for(int j=0;j<p;++j) if(br[b][j]==v) ok=false;
            if(!ok) continue;
            if(((sz[b]==2&&p==1)||(sz[b]==3&&p==2))&&v<br[b][p-1]) continue;
            br[b][p]=v;++cnt[v];gen(i+1,num+(v==num));--cnt[v];
        }
    }
    void run() {
        if(roots==2) for(int i=0;i<3;i++)mx[i]=-I(1000)*K*D;
        gen(0,0);
        std::cout << "roots="<<roots<<" kind="<<kind<<" patterns="<<patterns
                  <<" checks="<<checks<<" rejected="<<rejected<<" denominator="<<str((roots==1?1:1000)*K*D)<<'\n';
        for(int t=0;t<(roots==1?1:3);++t) {
            std::cout<<t<<" "<<str(mx[t])<<'\n';
            // Uniform target 399997/10^6; balanced-square budgets are
            // 412997/10^6 (matched), 386997/10^6 (unmatched).
            if(roots==1) assert(mx[t]<=I(kind>=2?773994:799994)*(K*D/1000000));
            else assert(mx[t]<=-I(t==2?12:6)*D);
        }
    }
};
int main() {
    for(int k=0;k<=3;++k) Census(1,k).run();
    for(int k=0;k<=2;++k) Census(2,k).run();
}
