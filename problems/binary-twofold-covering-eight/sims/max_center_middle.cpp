// Exact, symmetry-reduced middle-layer search for Q9 parity-extended coverings.
// This code enumerates ordered defect multiset rows modulo permutations within
// singleton classes, then all root-link graphs needed by the mod-2 identity.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pc9(int x){return __builtin_popcount((unsigned)x);}
int mod4(int x){return (x%4+4)%4;}
vector<int> triples,fours,fives;
array<int,512> ti,fi;
U vm[9],pm[9][9],fm[126],v1[126],v3[126],basis[9][28];
vector<U> links[9][5];
unordered_map<unsigned,vector<U>> indexed[9][5];
int exactD[9], center_tests=0, center_pass=0, first_missing=-1, second_missing=-1;
struct Group {int st,mask,n;};
long long nodes[16],leaves,canonical_leaves,link_trials,triples_ok,degree_ok,pair_ok,upper_ok,middle_ok,full_ok;
int C,X,K,Z,T,DM[2];
int low[9],def[126],rows[16],stat[9];
U defect_parity;
vector<int> sigs[16];
int coeff[5]={12,-3,2,-3,12};
int targetY;

void check_f3(U f3){
    ++link_trials;
    if(pc(f3)!=X)return;++triples_ok;
    for(int i=0;i<9;i++){
        int d=pc(f3&vm[i]);if(K==6 ? d!=exactD[i] : (d<low[i]||(d-low[i])%4))return;
    }++degree_ok;
    for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if(stat[i]+stat[j] && pc(f3&pm[i][j])<stat[i]+stat[j])return;
    ++pair_ok;
    for(int i=0;i<126;i++)if(pc(f3&fm[i])>2+def[i])return;
    ++upper_ok;
    vector<int> selected5;
    for(int i=0;i<126;i++){
        int v=fives[i],a=24+3*X;
        for(int j=0;j<K;j++)a+=coeff[pc9(v&rows[j])];
        a-=5*pc(f3&v1[i])+15*pc(f3&v3[i]);
        if(a==60)selected5.push_back(v);
        else if(a!=0)return;
    }
    assert((int)selected5.size()==targetY);
    ++middle_ok;
    cout<<"middle solution "<<C<<" "<<X<<" "<<K<<" "<<Z<<" #"<<middle_ok<<endl;
    // A middle-layer solution alone would invalidate this exclusion.
    // Do not infer a full covering from it.
}
void at_leaf(const vector<Group>& gs){
    ++leaves;
    int pos=0;fill(rows,rows+K,0);
    for(auto g:gs)for(int a=0;a<g.n;a++){
        stat[pos]=g.st;
        for(int j=0;j<K;j++)if((g.mask>>j)&1)rows[j]|=1<<pos;
        low[pos]=DM[g.st]+mod4(pc9(g.mask)-X-DM[g.st]);
        pos++;
    }
    assert(pos==9);
    // Row permutation pruning: order rows by invariant signatures. Every
    // unordered defect multiset has an ordering that satisfies this test.
    for(int i=0;i<K;i++){
        vector<int> s; s.push_back(pc9(rows[i]&(((1<<9)-1)^((1<<C)-1))));
        vector<int> aux;for(int j=0;j<K;j++)if(i!=j)aux.push_back(pc9(rows[i]&rows[j]));
        sort(aux.begin(),aux.end());s.insert(s.end(),aux.begin(),aux.end());sigs[i]=s;
        if(i&&sigs[i]<sigs[i-1])return;
    }
    // Canonicalize permutations within equal signature classes for K<=5.
    // Compare sorted incidence columns separately on the two classes.
    if(K<=5){
        vector<int> key[2];for(auto g:gs)for(int j=0;j<g.n;j++)key[g.st].push_back(g.mask);
        for(auto& q:key)sort(q.begin(),q.end());
        vector<int> p(K);iota(p.begin(),p.end(),0);
        while(next_permutation(p.begin(),p.end())){
            bool eq=true;for(int i=0;i<K;i++)if(sigs[i]!=sigs[p[i]]){eq=false;break;}if(!eq)continue;
            vector<int> q[2];
            for(auto g:gs){int mask=0;for(int i=0;i<K;i++)if((g.mask>>p[i])&1)mask|=1<<i;
                for(int j=0;j<g.n;j++)q[g.st].push_back(mask);}
            for(auto& a:q)sort(a.begin(),a.end());
            if(q[0]<key[0]||(q[0]==key[0]&&q[1]<key[1]))return;
        }
    }
    ++canonical_leaves;
    fill(def,def+126,0);defect_parity=0;
    for(int j=0;j<K;j++){
        ++def[fi[rows[j]]];
        defect_parity^=fm[fi[rows[j]]]; // downward incidence of this 4-set
    }
    if(K==6){
    // z=5 has one degree-two vertex in the complement edge-cover graph.
    // The other eight have degree one. The seven boundary vertices of
    // the layer-6 excess are the center and six matching endpoints.
    // e6_i is a multiple of 3, 0<=e6_i<=11. For fixed e4_i and
    // h_i, the congruence e4_i=d_i+x (mod 4) and the two-layer
    // identity determine d_i uniquely, since shifting d_i by 4 shifts e6_i by 15.
    pos=0;
    int e4[9],ep[9][9]={};
    for(auto g:gs)for(int a=0;a<g.n;a++)e4[pos++]=pc9(g.mask);
    for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=0;k<K;k++)if((rows[k]>>i&1)&&(rows[k]>>j&1))ep[i][j]++,ep[j][i]++;
    pos=0;
    for(auto g:gs){
        int center=pos;pos+=g.n;++center_tests;
        int zeros=0,sum=0,sum6=0;bool ok=true;
        for(int i=0;i<9;i++){
            exactD[i]=-1;int h=(i==center)?2:1;
            for(int d=low[i];d<=X;d+=4){
                int val=15*d+24*h+48-9*X-3*e4[i];
                if(val%4||val<0||val>44)continue;
                int e6=val/4;
                if(e6%3||(i==center&&e6==0))continue;
                assert(exactD[i]==-1);exactD[i]=d;sum6+=e6;zeros+=e6==0;
            }
            if(exactD[i]<0){ok=false;break;}sum+=exactD[i];
        }
        if(!ok||sum!=3*X||sum6!=33||zeros>2)continue;
        ++center_pass;
        int r=min_element(exactD,exactD+9)-exactD, d=exactD[r];assert(d<=X/3);
        U base=defect_parity;int k=0;
        for(int i=0;i<9;i++)if(i!=r)for(int j=i+1;j<9;j++)if(j!=r){
            if((defect_parity>>ti[(1<<r)|(1<<i)|(1<<j)])&1)base^=basis[r][k];
            k++;
        }
        assert(k==28&&!(base&vm[r]));
        // Pair congruence from summing the middle-layer equation over
        // 4-sets containing {r,i}: e4_ri == d_r+d_i+d_ri mod 3.
        int allowed[9]={};
        for(int i=0;i<9;i++)if(i!=r){
            for(int v=stat[i]+stat[r];v<=min(d,exactD[i]);v++)if((ep[r][i]-d-exactD[i]-v)%3==0)allowed[i]|=1<<v;
            if(!allowed[i])ok=false;
        }
        if(!ok)continue;
        function<void(int,int,unsigned)> visit=[&](int i,int left,unsigned key){
            if(i==9){if(!left){auto it=indexed[r][d].find(key);if(it!=indexed[r][d].end())for(U q:it->second)check_f3(base^q);}return;}
            if(i==r){visit(i+1,left,key);return;}
            for(int v=0;v<=min(d,left);v++)if(allowed[i]>>v&1)visit(i+1,left-v,key|(unsigned(v)<<(3*i)));
        };
        visit(0,2*d,0);
    }
        return;
    }
    const int slack=3*X-accumulate(low,low+9,0);
    assert(slack>=0&&slack%4==0);
    // If slack forces some group of roots to include a minimal-degree member,
    // use just that group. Otherwise use all root orbits and averaging.
    int forced=-1,forced_cost=100;
    for(int i=0;i<(int)gs.size();i++){
        int l=DM[gs[i].st]+mod4(pc9(gs[i].mask)-X-DM[gs[i].st]);
        int u=l+4*(slack/(4*gs[i].n));
        if(u<=X/3&&u<forced_cost){forced=i;forced_cost=u;}
    }
    pos=0;
    for(int gidx=0;gidx<(int)gs.size();gidx++){
        auto g=gs[gidx];int r=pos;pos+=g.n;
        if(forced>=0&&gidx!=forced)continue;
        int maxd=forced>=0?forced_cost:X/3;
        if(low[r]>maxd)continue;
        U base=defect_parity;int k=0;
        for(int i=0;i<9;i++)if(i!=r)for(int j=i+1;j<9;j++)if(j!=r){
            if((defect_parity>>ti[(1<<r)|(1<<i)|(1<<j)])&1)base^=basis[r][k];
            k++;
        }
        assert(k==28&&!(base&vm[r]));
        for(int d=low[r];d<=maxd;d+=4)for(U q:links[r][d])check_f3(base^q);
    }
}
void go(int depth,const vector<Group>&gs,int last_missing){
    int remain=K-depth,dsum=0;
    for(auto g:gs){int lo=100;for(int a=0;a<=remain;a++)lo=min(lo,DM[g.st]+mod4(pc9(g.mask)+a-X-DM[g.st]));dsum+=g.n*lo;}
    if(dsum>3*X)return;
    ++nodes[depth];
    if(depth==K){at_leaf(gs);return;}
    vector<Group> out;int len=gs.size(),suffix[11]={};for(int i=len-1;i>=0;i--)suffix[i]=suffix[i+1]+gs[i].n;
    function<void(int,int,int)> split=[&](int i,int left,int missing){
        if(i==len){if(!left&&missing>=last_missing&&(depth!=0||first_missing<0||missing==first_missing)&&(depth!=1||second_missing<0||missing==second_missing))go(depth+1,out,missing);return;}
        auto g=gs[i];int lo=max(0,left-suffix[i+1]),hi=min(left,g.n);
        for(int a=lo;a<=hi;a++){
            if(g.n-a)out.push_back({g.st,g.mask,g.n-a});
            if(a)out.push_back({g.st,g.mask|(1<<depth),a});
            split(i+1,left-a,missing+g.st*a);
            if(a)out.pop_back();if(g.n-a)out.pop_back();
        }
    };
    split(0,4,0);
}
void init(){
    ti.fill(-1);fi.fill(-1);
    for(int s=0;s<512;s++){
        int p=pc9(s);if(p==3){ti[s]=triples.size();triples.push_back(s);}if(p==4){fi[s]=fours.size();fours.push_back(s);}if(p==5)fives.push_back(s);
    }
    for(int t=0;t<84;t++){
        U b=U(1)<<t;int s=triples[t];
        for(int i=0;i<9;i++)if(s>>i&1){vm[i]|=b;for(int j=i+1;j<9;j++)if(s>>j&1)pm[i][j]|=b;}
        for(int i=0;i<126;i++){
            if((s&fours[i])==s)fm[i]|=b;
            if(pc9(s&fives[i])==1)v1[i]|=b;
            if((s&fives[i])==s)v3[i]|=b;
        }
    }
    for(int r=0;r<9;r++){
        int k=0;for(int i=0;i<9;i++)if(i!=r)for(int j=i+1;j<9;j++)if(j!=r)basis[r][k++]=pm[i][j];
        // A single root-link edge generates all triples containing that pair.
        vector<pair<int,int>> pairs;for(int i=0;i<9;i++)if(i!=r)for(int j=i+1;j<9;j++)if(j!=r)pairs.push_back({i,j});
        for(int d=0;d<=4;d++){
            function<void(int,int,U,unsigned)> rec=[&](int i,int left,U v,unsigned key){
                if(!left){if(K==6)indexed[r][d][key].push_back(v);else links[r][d].push_back(v);return;}
                for(int j=i;j<=28-left;j++)rec(j+1,left-1,v^basis[r][j],key+(1u<<(3*pairs[j].first))+(1u<<(3*pairs[j].second)));
            };
            rec(0,d,0,0);
        }
    }
}
int main(int argc,char**argv){
    assert(argc>=6&&argc<=8);if(argc>=7)first_missing=atoi(argv[6]);if(argc>=8)second_missing=atoi(argv[7]);C=atoi(argv[1]);X=atoi(argv[2]);K=atoi(argv[3]);Z=atoi(argv[4]);T=1;targetY=atoi(argv[5]);
    assert(6*X+5*targetY-252==K);assert(Z==5||Z==6);assert(C==7||C==8);assert(X/3<=4);assert(K<=6);if(K==6)assert(X==13&&Z==5&&targetY==36);
    DM[0]=(10-C)/2;DM[1]=(17-C)/2;init();
    go(0,{{0,0,C},{1,0,9-C}},0);
    cout<<"DONE c="<<C<<" x="<<X<<" k="<<K<<" z="<<Z<<" y="<<targetY<<" nodes=";for(int i=0;i<=K;i++)cout<<nodes[i]<<",";
    cout<<" leaves="<<leaves<<" canonical="<<canonical_leaves<<" links="<<link_trials<<" card="<<triples_ok<<" degree="<<degree_ok<<" pair="<<pair_ok<<" upper="<<upper_ok<<" middle="<<middle_ok<<" center_tests="<<center_tests<<" center_pass="<<center_pass<<endl;
    if(middle_ok)return 1;
}
