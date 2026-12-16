// Exact all-rank normalized search for 12-point even-difference XOR sets.
// C++17: c++ -O3 -std=c++17 affine12_normal_agent90.cpp -o affine12
// ./affine12 [optional-output-path]
// Finite exhaustive theorem: every 12-subset may be translated to contain
// zero; choose an affine basis among the other eleven points and apply GL(r,2)
// to make the basis e_0,...,e_(r-1). The remaining 11-r points are distinct,
// nonzero, and non-basis. Thus the enumeration covers every affine type.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
static uint64_t cases_[12]={},valid_[12]={},period_[12]={},
    aperiod_[12]={},polar_[12][12]={},inside_[12]={},outside_[12]={};
static uint64_t visits_[12]={};
static int pts[12],plen,rk;
static uint64_t parity[32];
static FILE *witnesses;
static void toggle(int delta) {
    parity[delta>>6] ^= (uint64_t(1) << (delta&63));
}
static int rank_of(int* rows,int n,int* basis) {
    int k=0;
    for(int i=0;i<n;++i){
        int x=rows[i];
        for(int j=0;j<k;++j)x=min(x,x^basis[j]);
        if(x)basis[k++]=x;
    }
    return k;
}
static void success() {
    valid_[rk]++;
    bool period=false;
    for(int d=1;d<(1<<rk);++d){
        bool works=true;
        for(int i=0;i<12 && works;++i){
            bool found=false;
            for(int j=0;j<12;++j)if((pts[i]^d)==pts[j]){found=true;break;}
            if(!found)works=false;
        }
        if(works){period=true;break;}
    }
    if(period)period_[rk]++;else aperiod_[rk]++;
    // The polarization of q(h)=w_T(h)/2 mod 2 has matrix
    // B_ij = sum_{x in T} x_i x_j mod 2.
    int rows[11]={},basis[11]={};
    for(int i=0;i<rk;++i)for(int j=0;j<rk;++j){
        int bit=0;
        for(int z=0;z<12;++z)
            bit^=((pts[z]>>i)&1)&((pts[z]>>j)&1);
        rows[i]|=bit<<j;
    }
    int polar_rank=rank_of(rows,rk,basis);
    polar_[rk][polar_rank]++;
    if(polar_rank==2) {
        const int u=basis[0],v=basis[1];
        int ell=0;
        for(int i=0;i<rk;++i){
            int neg=0;
            for(int j=0;j<12;++j)neg+=(pts[j]>>i)&1;
            int value=((neg/2)&1)^(((u>>i)&1)&((v>>i)&1));
            ell|=value<<i;
        }
        bool inside=ell==0 || ell==u || ell==v || ell==(u^v);
        if(inside)inside_[rk]++;else outside_[rk]++;
    }
    if(witnesses)for(int i=0;i<12;++i)
        fprintf(witnesses,"%d%c",pts[i],i==11?'\n':' ');
}
static void dfs(const vector<int>& opts,int pos,int left) {
    ++visits_[rk];
    if(left==0) {
        ++cases_[rk];
        for(uint64_t u:parity)if(u)return;
        success();
        return;
    }
    for(int i=pos;i<=(int)opts.size()-left;++i){
        int x=opts[i];
        for(int j=0;j<plen;++j)toggle(x^pts[j]);
        pts[plen++]=x;
        dfs(opts,i+1,left-1);
        --plen;
        for(int j=0;j<plen;++j)toggle(x^pts[j]);
    }
}
int main(int argc,char** argv){
    if(argc>2){fprintf(stderr,"usage: affine12 [output-path]\n");return 2;}
    witnesses=fopen(argc==2?argv[1]:"affine12_good.txt","wb");
    if(!witnesses){perror("fopen");return 2;}
    for(rk=4;rk<=11;++rk){
        plen=1+rk;pts[0]=0;
        for(int i=0;i<rk;++i)pts[i+1]=1<<i;
        fill(parity,parity+32,0);
        for(int i=0;i<plen;++i)for(int j=0;j<i;++j)
            toggle(pts[i]^pts[j]);
        vector<int> opts;
        for(int x=1;x<(1<<rk);++x)
            if((x&(x-1))!=0)opts.push_back(x);
        dfs(opts,0,12-plen);
        printf("rank %d cases %llu good %llu period %llu aperiodic %llu polar0 %llu polar2 %llu polar4 %llu inside %llu outside %llu visits %llu\n",
            rk,(unsigned long long)cases_[rk],(unsigned long long)valid_[rk],
            (unsigned long long)period_[rk],(unsigned long long)aperiod_[rk],
            (unsigned long long)polar_[rk][0],(unsigned long long)polar_[rk][2],
            (unsigned long long)polar_[rk][4],(unsigned long long)inside_[rk],
            (unsigned long long)outside_[rk],(unsigned long long)visits_[rk]);
    }
    fclose(witnesses);
    const uint64_t expected[12]={0,0,0,0,25,1111,21,0,0,0,0,0};
    for(int r=4;r<=11;++r)if(valid_[r]!=expected[r])return 3;
    return 0;
}
