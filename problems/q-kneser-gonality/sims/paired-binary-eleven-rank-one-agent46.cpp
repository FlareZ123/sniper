// Exact paired-compatible norm-block pair census. The included source defines
// field arithmetic and the complete high-block DFS; its main is not called.
#define main block_census_main
#include "paired-binary-eleven-all-block-agent46.cpp"
#undef main
struct Rep { uint32_t C; int b; };
vector<Rep> reps;
U lineMask[64]; int coeff[32][64], bn[64][8];
vector<U> cache(1<<25); vector<uint8_t> flags(1<<25);
void initPairs(){
    for(int b=1;b<64;b++) for(int n=1;n<8;n++) lineMask[b]|=1ULL<<km[b][n];
    for(auto h:highs) for(int b=1;b<64;b++)
        if((b^8) && !(h.S&lineMask[b]) && !(h.S&lineMask[b^8])) reps.push_back({h.C,b});
    for(int x=0;x<32;x++) for(int t=1;t<64;t++){
        int tq=1; for(int j=0;j<8;j++) tq=km[tq][t];
        coeff[x][t]=km[xv[x]^t][inv[tq]];
    }
    for(int b=0;b<64;b++) for(int n=1;n<8;n++) bn[b][n]=km[b][inv[n]];
}
void forbiddenCoeffs(uint32_t C){
    if(flags[C]) return;
    int col[5], ys[32]={};
    for(int j=0;j<5;j++) col[j]=(C>>(5*j))&31;
    U F=1ULL<<coeff[0][1]; bool nonsing=true;
    for(int x=1;x<32;x++){
        ys[x]=ys[x&(x-1)]^col[__builtin_ctz(x)]; int t=xv[ys[x]];
        nonsing &= t!=0;
        if(t) F|=1ULL<<coeff[x][t];
        F|=1ULL<<coeff[x][t^1]; // t lies in X, so t^1 is nonzero
    }
    cache[C]=F; flags[C]=nonsing?1:2;
}
uint8_t forbiddenMask(uint32_t C,int b){
    forbiddenCoeffs(C); U F=cache[C]; uint8_t m=flags[C]==2 || b==0;
    for(int n=1;n<8;n++) if(F>>bn[b][n]&1) m|=1<<n;
    return m;
}
int main(int argc,char**argv){
    if(argc>1) delta=atoi(argv[1]); if(argc>2) rho=atoi(argv[2]);
    setup(); highdfs(0,1,1,3,0); initPairs();
    uint32_t I=0; for(int j=0;j<5;j++) I|=(1U<<j)<<(5*j);
    long long pairs=0, zeroOnly=0, zeroShape=0, bad=0;
    for(size_t i=0;i<reps.size();i++) for(size_t j=0;j<i;j++){
        pairs++;
        uint32_t C=reps[i].C^reps[j].C; int b=reps[i].b^reps[j].b;
        auto a=forbiddenMask(C,b), c=forbiddenMask(C^I,b^8);
        if((a|c)&254) continue;
        zeroOnly++;
        if(C==0 || C==I) zeroShape++; else bad++;
    }
    assert(bad==0 && zeroShape==zeroOnly);
    const int expected[4][4]={{36294,12098,12098,12098},{36292,12102,12102,12096},{36292,12096,12102,12102},{36292,12102,12096,12102}};
    assert(zeroOnly==expected[delta/2][rho/2]);
    cout<<"delta="<<delta<<" rho="<<rho<<" reps="<<reps.size()<<" pairs="<<pairs<<" zero-only="<<zeroOnly<<" high-zero-or-I="<<zeroShape<<" PASS\n";
}
