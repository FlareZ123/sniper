/* Exact double-coset census for the diagonal S_m on two layers.
 * Compile: g++ -O3 -std=c++17 diagonal_necklaces1.cpp -o census
 * Run: ./census 9    (exhaustive for all representatives)
 *      ./census 12 analytic
 * In analytic mode only the four persistent obstruction types and the
 * odd-m layer-swap obstruction are skipped. Their all-order proofs are
 * in the accompanying manuscript, with the signed-incidence certificate
 * in diagonal_port1.py. Every other positive classification has a
 * literal, exactly checked permutation witness. A seeded permutation
 * pool accelerates the search; exhaustive lexicographic search follows
 * if the pool fails. Thus random sampling never certifies exclusion.
 */
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using P=vector<int>;
struct Comp {string s;int n;P p;int odd;};
vector<Comp> comps;
int m,n;
vector<P> gs;
long long tested=0,bad=0,allcosets=0,gchecks=0,analyticneg=0,fallback=0;
long long persistent=0,crossodd=0,unpredicted=0;
bool use_analytic=false;
P p;

// F_i=(a_i,b_i) encoded 2a_i+b_i. Reverse traversal replaces
// F_i by (1-a_i,1-b_{i-1}) and reverses the order of the indices.
string canon(const string& s){
    int k=s.size();string best=s,rev(k,'0');
    for(int i=0;i<k;++i){int u=s[(k-i)%k]-'0',v=s[(k-i-1)%k]-'0';rev[i]='0'+2*(1-u/2)+(1-v%2);}
    for(const auto& r:{s,rev})for(int i=0;i<k;++i)best=min(best,r.substr(i)+r.substr(0,i));
    return best;
}
int parity(const P& p){
    int nn=p.size(),ct=0;uint32_t vis=0;
    for(int i=0;i<nn;++i)if(!(vis>>i&1)){++ct;int j=i;do{vis|=1u<<j;j=p[j];}while(j!=i);}
    return (nn-ct)%2;
}
P mkcomp(const string& s){
    int k=s.size();P p(2*k,-1);
    for(int i=0;i<k;++i){int u=s[i]-'0',v=s[(i+1)%k]-'0';p[2*i+u/2]=2*i+u%2;p[2*((i+1)%k)+1-v/2]=2*i+1-u%2;}
    auto q=p;sort(q.begin(),q.end());for(int i=0;i<2*k;++i)assert(q[i]==i);
    return p;
}
// Enumerate EVERY length-k word in base 4. A rotation is a cyclic
// shift of its 2-bit digits; reject a word as soon as a smaller rotation
// occurs. Then compare with the reverse-traversal orbit. No necklace
// generator or orbit-size formula is assumed.
void allwords(int k){
    uint32_t lim=1u<<(2*k), mask=lim-1;
    for(uint32_t w=0;w<lim;++w){
        uint32_t z=w;bool minrot=true;
        for(int i=1;i<k;++i){z=((z<<2)&mask)|(z>>(2*k-2));if(z<w){minrot=false;break;}}
        if(!minrot)continue;
        string s(k,'0');z=w;
        for(int i=k-1;i>=0;--i){s[i]+=z&3;z>>=2;}
        if(s!=canon(s))continue;
        auto p=mkcomp(s);comps.push_back({s,k,p,parity(p)});
    }
}
bool paired(const P& x,const P& g){
    uint32_t vis=0,odd=0;
    for(int i=0;i<n;++i)if(!(vis>>i&1)){
        int j=i,len=0;do{vis|=1u<<j;++len;int z=x[j];j=2*g[z/2]+z%2;}while(j!=i);
        odd^=1u<<(len-1);
    }
    return !odd;
}
void check(const vector<int>& cs,int odd){
    ++allcosets;if(odd)return;++tested;
    int at=0,nontrivial=0;string single;bool allcross=true;
    for(int ci:cs){const auto& c=comps[ci];
        if(c.s!="0"){++nontrivial;single=c.s;}
        for(int i=0;i<2*c.n;++i){p[at+i]=at+c.p[i];if(c.p[i]%2==i%2)allcross=false;}
        at+=2*c.n;
    }
    bool pred1=nontrivial==1&&(single=="01"||single=="02"||single=="0013"||single=="0032");
    bool pred2=m%2==1&&allcross;
    bool ok=false;
    if(use_analytic&&(pred1||pred2)){++analyticneg;}
    else{
        for(const auto& g:gs){++gchecks;if(paired(p,g)){ok=true;break;}}
        if(!ok){
            ++fallback;P g(m);iota(g.begin(),g.end(),0);
            do{++gchecks;if(paired(p,g)){ok=true;break;}}while(next_permutation(g.begin(),g.end()));
        }
    }
    assert(!(ok&&(pred1||pred2)));
    if(!ok){
        ++bad;persistent+=pred1;crossodd+=pred2;unpredicted+=!pred1&&!pred2;
        cout<<"excluded ";for(int ci:cs)cout<<comps[ci].s<<"/";cout<<"\n";
    }
}
void gen(int rem,int start,vector<int>& cs,int odd){
    if(!rem){check(cs,odd);return;}
    for(int i=start;i<(int)comps.size()&&comps[i].n<=rem;++i){cs.push_back(i);gen(rem-comps[i].n,i,cs,odd^comps[i].odd);cs.pop_back();}
}
int main(int argc,char** argv){
    m=atoi(argv[1]);n=2*m;if(m<1||m>15)return 1;use_analytic=argc>2&&string(argv[2])=="analytic";
    for(int k=1;k<=m;++k)allwords(k);
    P g(m);iota(g.begin(),g.end(),0);gs.push_back(g);
    mt19937 rng(1);for(int i=0;i<4096;++i){shuffle(g.begin(),g.end(),rng);gs.push_back(g);}
    p.resize(n);vector<int> cs;gen(m,0,cs,0);
    cerr<<"m="<<m<<" total="<<allcosets<<" even="<<tested<<" excluded="<<bad<<" persistent="<<persistent<<" crossodd="<<crossodd<<" unexpected="<<unpredicted<<" analytic_neg="<<analyticneg<<" fallback="<<fallback<<" checks="<<gchecks<<"\n";
}
