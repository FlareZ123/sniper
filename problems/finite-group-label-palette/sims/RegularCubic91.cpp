// Regular minimum-active-degree-three singleton-cut completion.
#define main prior_star_main
#include "StarSupport91.cpp"
#undef main

long long centerParallel=0;
void regularProfile() {
    if(!geo())return;
    ++nvalid;
    // Any extra center pair in a nonfull star is a positive even bundle
    // to one leaf z. At least one other leaf is not adjacent to z.
    int k=0,z=-1;
    for(int j=0;j<3;j++){
        assert(mul[2*j+1]==0);
        if(mul[2*j]){k++;z=j+1;assert(mul[2*j]==2||mul[2*j]==4);}
    }
    if(k){centerParallel++;assert(k==1);bool found=false;
        for(int i=1;i<4;i++)if(i!=z){int e=edgeIndex(i,z);if(mul[e]+mul[e+1]==0)found=true;}
        assert(found);
    }
}
void regEdges(U m,int j) {
    nodes[j]++;if(j==12){regularProfile();return;}
    int a=ep[j/2][0],b=ep[j/2][1];U t=m;
    for(int k=0;k<=5;k++){mul[j]=k;deg[a]+=k;deg[b]+=k;regEdges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t,true))break;}mul[j]=0;
}
void regRec(U m,int rem,int start) {
    if(!gs.empty()){ng++;if(rem%2==0){evenGroups++;regEdges(m,0);}}
    for(int i=start;i<(int)types.size();i++){auto g=types[i];if(mass(g)>rem)continue;for(int p=0;p<2;p++){
        U t=canon(conv(m,group(g,p)));if(!allowed(t,true))continue;
        for(int j=0;j<4;j++)deg[j]+=g[j];gs.push_back(g);ps.push_back(p);regRec(t,rem-mass(g),i);ps.pop_back();gs.pop_back();
        for(int j=0;j<4;j++)deg[j]-=g[j];
    }}
}
void cubicStar() {
    // Literal counts, not normalized supports. Test each fixed low sector.
    // A pure triangle-free cubic star with connected complement has six
    // leaf stubs in one parity group (0,2,2,2).
    bool hit[16][8]{};
    for(int s=0;s<8;s++)for(int t=0;t<64;t++){
        int x[4]={__builtin_popcount((unsigned)s),0,0,0};
        for(int i=1;i<4;i++)x[i]=((s>>(i-1))&1)+((t>>(2*(i-1)))&1)+((t>>(2*(i-1)+1))&1);
        int p=0,h=0;for(int i=0;i<4;i++)p|=(x[i]&1)<<i;
        for(int i=1;i<4;i++)h|=(((x[i]>>1)^(x[0]>>1))&1)<<(i-1);
        hit[p][h]=true;
    }
    int misses=0;
    for(int p=0;p<16;p++)for(int h=0;h<8;h++)if(!hit[p^1][h]){
        misses++;int equal=0;for(int i=1;i<4;i++)equal+=((p&1)==((p>>i)&1));assert(equal==1);
    }
    assert(misses==6);cout<<"pure cubic connected-complement missing "<<misses<<" all one equal baseline neighbor\n";
}
void k33() {
    using R6=array<int,6>;
    R6 counts[512]{};
    for(int m=0;m<512;m++)for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(m>>(3*i+j)&1){counts[m][i]++;counts[m][j+3]++;}
    int n=0,single=0;
    for(int t=0;t<(1<<18);t++){
        R6 b{},c{};int p=0;for(int i=0;i<6;i++){b[i]=(t>>(3*i))&3;c[i]=(t>>(3*i+2))&1;p^=(b[i]&1)^c[i];}if(!p)continue;
        n++;bool ok=false,one=false;
        for(int m=0;m<512;m++){
            R6 f{},q{};int nf=0;for(int i=0;i<6;i++){int r=b[i]+counts[m][i];f[i]=(r&1)^c[i];q[i]=((r>>1)&1)^c[i];nf+=f[i];}
            bool safe=true;for(int i=0;i<3;i++)for(int j=3;j<6;j++)if(f[i]!=f[j]&&q[i]!=q[j])safe=false;
            if(safe){ok=true;if(nf==1){one=true;break;}}
        }
        assert(ok);single+=one;
    }
    assert(n==131072);cout<<"K33 odd types "<<n<<" single-center solved "<<single<<"\n";
}
int main(){init();for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++){
    R g{x,y,z,w};if(mass(g)>=4||g==R{0,1,1,1})types.push_back(g);}
    deg={3,1,1,1};regRec(base,12,0);
    cout<<"profiles "<<nvalid<<" center-parallel "<<centerParallel<<"\n";assert(nvalid==70);
    cubicStar();k33();cout<<"PASS\n";
}
