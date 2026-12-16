// Exact order-eight tournament census and finite saturation assignment.
// g++ -O3 -std=c++17 verify_order_eight_agent60.cpp -o verify8
// ./verify8 [output directory]; requires about 540 MB RAM.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
const int K=8, C=6880, M=28;
vector<uint16_t> cl(1u<<M,UINT16_MAX);
vector<uint32_t> reps;
int pairidx[K][K]; uint32_t m1[K-1],m2[K-1],flipbit[K-1]; int d2[K-1];
uint32_t swapadj(uint32_t x,int i){
    uint32_t t=((x>>1)^x)&m1[i];x^=t^(t<<1);
    if(d2[i]){t=((x>>d2[i])^x)&m2[i];x^=t^(t<<d2[i]);}
    return x^flipbit[i];
}
void enumerate_classes(){
    int k=0;
    for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)pairidx[i][j]=pairidx[j][i]=k++;
    for(int i=0;i<K-1;i++){
        for(int j=0;j<i;j++)m1[i]|=1u<<pairidx[j][i];
        for(int j=i+2;j<K;j++)m2[i]|=1u<<pairidx[i][j];
        d2[i]=K-i-2;flipbit[i]=1u<<pairidx[i][i+1];
    }
    // Steinhaus-Johnson-Trotter: visit every permutation by adjacent swaps.
    vector<int> p(K),dir(K,-1),swaps;iota(p.begin(),p.end(),0);
    set<vector<int>> seen;seen.insert(p);
    while(true){
        int largest=-1,pos=-1;
        for(int j=0;j<K;j++){
            int q=j+dir[p[j]];
            if(q>=0&&q<K&&p[j]>p[q]&&p[j]>largest){largest=p[j];pos=j;}
        }
        if(pos<0)break;
        int q=pos+dir[largest];swaps.push_back(min(pos,q));swap(p[pos],p[q]);
        assert(seen.insert(p).second);
        for(int i=largest+1;i<K;i++)dir[i]*=-1;
    }
    assert(seen.size()==40320 && swaps.size()==40319);
    // Check bit-swap formula on the affine basis (zero and all singleton masks).
    for(int i=0;i<K-1;i++)for(int k=-1;k<M;k++){
        uint32_t a=k<0?0:1u<<k,b=0;
        vector<int> perm(K);iota(perm.begin(),perm.end(),0);swap(perm[i],perm[i+1]);
        for(int u=0;u<K;u++)for(int v=u+1;v<K;v++){
            int x=perm[u],y=perm[v];bool e=(a>>pairidx[x][y])&1;
            if(x>y)e=!e;
            if(e)b|=1u<<pairidx[u][v];
        }
        assert(swapadj(a,i)==b);
    }
    for(uint32_t a=0;a<(1u<<M);a++){
        if(cl[a]!=UINT16_MAX)continue;
        assert(reps.size()<UINT16_MAX);uint16_t l=reps.size();reps.push_back(a);
        uint32_t x=a;cl[x]=l;
        for(int i:swaps){x=swapadj(x,i);assert(cl[x]==UINT16_MAX||cl[x]==l);cl[x]=l;}
    }
    assert(reps.size()==C);cout<<"Order 8: "<<reps.size()<<" isomorphism classes\n";
}
int n;U A[64],all;
int p[K],shiftAt[K];
// Add a vertex v to the ordered chosen prefix. The pair-bit indexing
// is fixed for the final K positions, so contributions can accumulate.
int idx(int i,int j){return i*(2*K-i-1)/2+(j-i-1);}
int addmask(int mask,int k,int v){for(int i=0;i<k;i++)mask|=((A[p[i]]>>v)&1)<<idx(i,k);return mask;}
void enumrec(int k,U s,int mask,bitset<C>&seen,const bitset<C>&want){if(k==K){int i=cl[mask];if(want[i])seen.set(i);return;}while(__builtin_popcountll(s)>=K-k){if(seen==want)return;int v=__builtin_ctzll(s);s&=s-1;int q=addmask(mask,k,v);p[k]=v;enumrec(k+1,s,q,seen,want);}}
void setup(int q,U R){n=q;all=(1ull<<n)-1;for(int i=0;i<n;i++)A[i]=((R<<i)|(R>>(n-i)))&all;}
U residues(int q){U r=0;for(int i=1;i<q;i++)r|=1ull<<((i*i)%q);return r;}
U signedR(int q,U m){U r=0;for(int d=1;d<=(q-1)/2;d++)r|=1ull<<((m>>(d-1)&1)?d:q-d);return r;}
bitset<C> sat(int q,U R,bool pal,const bitset<C>&want){if(q<K)return {};setup(q,R);p[0]=0;bitset<C>before;enumrec(1,all^1,0,before,want);auto cand=want&~before;if(cand.none())return {};U ds=pal?2:R;for(U arcs=ds;arcs&&cand.any();arcs&=arcs-1){int d=__builtin_ctzll(arcs);p[0]=0;p[1]=d;A[0]^=1ull<<d;A[d]^=1;bitset<C>post;enumrec(2,all^1^(1ull<<d),0,post,cand);A[0]^=1ull<<d;A[d]^=1;cand&=post;}return cand;}
int main(int argc,char**argv){
    string dir=argc>1?argv[1]:".";filesystem::create_directories(dir);
    enumerate_classes();bitset<C> todo;todo.set();ofstream out(dir+"/h8_finite.txt");
    for(int q:{11,19,23,31,43,47}){
        auto newc=sat(q,residues(q),true,todo);
        for(int i=0;i<C;i++)if(newc[i])out<<i<<" P "<<q<<" 0\n";
        todo&=~newc;
    }
    for(auto [q,m]:vector<pair<int,U>>{{11,1},{13,1},{13,5},{17,5},{19,5},{25,141},{27,299},{29,355},{19,17},{21,4},{21,5},{21,6},{21,8},{21,9},{21,10},{21,11},{21,12},{21,13},{21,16},{21,19},{21,20},{21,21},{21,26},{21,36},{21,38},{21,44},{21,46},{21,49},{21,53},{21,58},{21,86},{21,113},{21,395},{23,20},{23,22},{23,246},{25,18},{25,41},{25,142},{29,40},{29,81},{29,457}}){
        auto newc=sat(q,signedR(q,m),false,todo);
        for(int i=0;i<C;i++)if(newc[i])out<<i<<" C "<<q<<" "<<m<<"\n";
        todo&=~newc;
    }
    ofstream r(dir+"/reps8.txt");for(uint32_t a:reps)r<<a<<'\n';
    ofstream u(dir+"/h8_unsolved.txt");for(int i=0;i<C;i++)if(todo[i])u<<i<<'\n';
    cout<<"Finite saturated hosts: "<<C-todo.count()<<"; lex stage: "<<todo.count()<<endl;
}
