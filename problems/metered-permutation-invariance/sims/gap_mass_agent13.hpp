// Exact first-exterior-hole compression of selective chronological-block masses.
// Included in the pinned A15 selective batch source after setup/Plan.
struct GapShape13 {
    unsigned rad=1;
    vector<Z> tab[2];
};
static vector<GapShape13> GM13;
static I E13[8][24], MN13[8], MX13[8], EMIN13[8], EMAX13[8];
static vector<vector<I>> WN13;
static bool weighted13=false;
constexpr I WK13=65536, IN13=1024, MS13=65536;

static Z ceil13(Z a,Z b){assert(a>=0&&b>0);return a/b+(a%b!=0);}
static I i13(Z a){assert(a>=INT64_MIN&&a<=INT64_MAX);return (I)a;}
static U u13(Z a){assert(a>=0&&a<=(Z)UINT64_MAX);return (U)a;}
static I floor13(Z a,Z b){assert(b>0);return i13(a/b-(a<0&&a%b!=0));}
static Z pow13(Z a,int b){Z v=1;while(b--)v*=a;return v;}
static int gap13(Q y,Q occ){Q a=(ALL^occ)&~((y<<1)-1);return (a?first(a):n)-first(y);}
static unsigned radix13(Q S){
    unsigned d=1;
    for(Q v=S;v;v^=low(v)){
        Q y=low(v),rest=v^y;
        d*=(rest?first(rest):n)-first(y);
    }
    return d;
}
static unsigned signature13(Q S,Q O){
    assert(!(S&O));Q holes=ALL^(S|O);
    unsigned k=0,stride=1;
    for(Q v=S;v;v^=low(v)){
        Q y=low(v),rest=v^y;int a=first(y),b=rest?first(rest):n,d=b-a;
        Q interval=((1u<<b)-1)&~((y<<1)-1);
        Q h=holes&interval;int j=(h?first(h):b)-a-1;
        assert(0<=j&&j<d);k+=stride*j;stride*=d;
    }
    return k;
}
static Q completion13(Q S,unsigned k){
    Q O=ALL^S;
    for(Q v=S;v;v^=low(v)){
        Q y=low(v),rest=v^y;int a=first(y),b=rest?first(rest):n,d=b-a;
        unsigned j=k%d;k/=d;
        if(j+1<(unsigned)d)O^=1u<<(a+j+1);
    }
    assert(!k&&!(O&S));return O;
}
static Z mw13(Q O,Q S,int ori,int mode){
    assert(!(O&S));
    if(!S){assert(ori==0);return 1;}
    auto &g=GM13[S];unsigned k=signature13(S,O);
    assert(k<g.rad&&(U)ori*g.rad+k<g.tab[mode].size());
    return g.tab[mode][(U)ori*g.rad+k];
}
// Exact dyadic weights; profile normalizations are computed by literal order
// minima rather than relying on a sorted exchange argument after rounding.
static void weights13(){
    assert(n<=17&&maxb<=4);
    int c[17]={10000,9459,9422,9638,9776,9910,9985,10060,10098,10138,10161,10180,10197,10222,10257,10278,10282};
    for(int y=0;y<L;y++)c[y]=10000;
    for(int j=0;j<maxb;j++){
        EMIN13[j]=INT64_MAX;EMAX13[j]=0;
        for(int y=0;y<n;y++){
            I w=i13(ceil13(WK13*pow13(c[y],j),pow13(10000,j)));
            assert(4*w>=3*WK13&&4*w<=5*WK13);
            E13[j][y]=w;EMIN13[j]=min(EMIN13[j],w);EMAX13[j]=max(EMAX13[j],w);
        }
    }
    WN13.resize(ALL+1);
    for(int b=1;b<=maxb;b++){
        MN13[b]=INT64_MAX;MX13[b]=0;
        Z den=pow13(WK13,b-1);
        for(Q S:comb[b]){
            int l=pop(S&LOW);WN13[S].assign(P[b][l],INT64_MAX);
            vector<int> sites;for(Q v=S;v;v^=low(v))sites.push_back(first(v));
            do{
                int code=0,j=0;
                for(Q v=S&LOW;v;v^=low(v),j++){
                    auto it=find(sites.begin(),sites.end(),first(v));
                    code|=(int(it-sites.begin())<<(3*j));
                }
                int ori=ordrank[b][l][code];assert(ori>=0);
                Z prod=1;for(int a=0;a<b;a++)prod*=E13[a][sites[a]];
                I w=i13(prod/den);
                assert(w>WK13/4);
                WN13[S][ori]=min(WN13[S][ori],w);
            }while(next_permutation(sites.begin(),sites.end()));
            for(I w:WN13[S]){
                assert(w<INT64_MAX&&w>WK13/4);
                MN13[b]=min(MN13[b],w);MX13[b]=max(MX13[b],w);
            }
        }
        cout<<"weight normalization b="<<b<<" min="<<MN13[b]<<" max="<<MX13[b]<<"\n";
    }
}
static void initMass13(bool makeWeighted){
    GM13.resize(ALL+1);
    for(int b=1;b<=maxb;b++){
        U count=0,old=0;
        #pragma omp parallel for reduction(+:count,old) schedule(dynamic,8)
        for(U jj=0;jj<C[n][b];jj++){
            Q S=comb[b][jj];int l=pop(S&LOW);
            auto &g=GM13[S];g.rad=radix13(S);
            U len=P[b][l]*g.rad;
            count+=len;old+=P[b][l]*(1u<<(n-b));
            g.tab[0].assign(len,0);if(makeWeighted)g.tab[1].assign(len,0);
            for(unsigned k=0;k<g.rad;k++){
                Q O=completion13(S,k);assert(signature13(S,O)==k);
                for(int ori=0;ori<(int)P[b][l];ori++){
                    int code=ordcode[b][l][ori],a=0;Q allowed=S&HIGH;
                    for(Q v=S&LOW;v;v^=low(v),a++)
                        if(((code>>(3*a))&7)==b-1){allowed=low(v);break;}
                    Z sum0=0,sum1=0;
                    for(Q v=allowed;v;v^=low(v)){
                        Q y=low(v),Sm=S^y;int nc=code;
                        if(y&LOW){
                            int i=pop((S&LOW)&(y-1));
                            nc=(code&((1<<(3*i))-1))|((code>>(3*(i+1)))<<(3*i));
                        }
                        int o2=ordrank[b-1][pop(Sm&LOW)][nc];assert(o2>=0);
                        I g0=gap13(y,O|Sm);
                        sum0+=mw13(O,Sm,o2,0)*g0;
                        if(makeWeighted)sum1+=mw13(O,Sm,o2,1)*g0*E13[b-1][first(y)];
                    }
                    g.tab[0][(U)ori*g.rad+k]=sum0;
                    if(makeWeighted)g.tab[1][(U)ori*g.rad+k]=sum1;
                }
            }
        }
        cout<<"mass b="<<b<<" compressed="<<count<<" uncompressed="<<old<<" modes="<<(makeWeighted?2:1)<<"\n";
    }
}
// Independent permutation expansion: test ALL outside masks, not merely
// the canonical completion used in table construction.
static void checkMass13(){
    assert(n<=9&&maxb<=4);U cases=0;
    for(int b=1;b<=maxb;b++)for(Q S:comb[b]){
        int l=pop(S&LOW);Q outside=ALL^S;
        for(Q O=outside;;O=(O-1)&outside){
            vector<Z> c0(P[b][l]),c1(P[b][l]);
            vector<int> v;for(Q x=S;x;x^=low(x))v.push_back(first(x));
            do{
                int code=0,j=0;
                for(Q x=S&LOW;x;x^=low(x),j++)
                    code|=(int(find(v.begin(),v.end(),first(x))-v.begin())<<(3*j));
                int ori=ordrank[b][l][code];assert(ori>=0);
                Q occ=O;Z x0=1,x1=1;
                for(int a=0;a<b;a++){
                    int y=v[a],g=0;
                    for(int pref=0;pref<n;pref++){
                        int parked=-1;
                        for(int x=pref;x>=0;x--)if(!(occ>>x&1)){parked=x;break;}
                        g+=parked==y;
                    }
                    assert(g>0);x0*=g;x1*=g*E13[a][y];occ|=1u<<y;
                }
                c0[ori]+=x0;c1[ori]+=x1;
            }while(next_permutation(v.begin(),v.end()));
            for(int ori=0;ori<(int)P[b][l];ori++){
                assert(c0[ori]==mw13(O,S,ori,0));
                assert(c1[ori]==mw13(O,S,ori,1));cases++;
            }
            if(!O)break;
        }
    }
    cout<<"MASS13_EXACT_PASS "<<cases<<"\n";
}
static I rawBound13(int b,int r,I vmax){
    I v=i13(ceil13((Z)vmax*WK13*IN13,MN13[b]));
    for(int j=b-1;j>=b-r;j--)
        v=i13(ceil13((Z)v*n*EMAX13[j],EMIN13[j]));
    return v;
}
static I divisor13(int b,I vmax){
    return max<I>(1,i13(ceil13((Z)rawBound13(b,b,vmax)*MX13[b],(Z)WK13*IN13*CAP)));
}
// Scaled positive masses. All rounding is UP; negative dot products are
// therefore lower bounds on the signed classical mass (upper count bounds).
static Z mulMass13(Z a,Z b){return (ceil13((Z)a*b,MS13));}
static Z fullMass13(Q O,Q S,int ori){
    if(!weighted13)return (mw13(O,S,ori,0));
    int b=pop(S);assert(b>0);
    return (ceil13(MS13*mw13(O,S,ori,1),pow13(WK13,b-1)*WN13[S][ori]));
}
static Z prefixMass13(Q O,Q S,int ori){
    if(!weighted13)return (mw13(O,S,ori,0));
    return (ceil13(MS13*mw13(O,S,ori,1),pow13(WK13,pop(S))));
}
static Z combineMass13(Z a,Z b){return weighted13?mulMass13(a,b):((Z)a*b);}
static Z frozenMass13(int slot,const Q*m,const int*o,Q occ){
    Z w=weighted13?MS13:1;
    for(int z=1;z<B;z++){
        int i=(slot+z)%B;w=combineMass13(w,fullMass13(occ,m[i],o[i]));occ|=m[i];
    }
    return w;
}
static Z dotBoundary13(int slot,Q pool,const Q*m,const int*o,const Plan&pl,const I*f){
    Z base=frozenMass13(slot,m,o,0);Q occ=ALL^pool;Z sum=0;
    for(int j=0;j<pl.K;j++){
        Z w=combineMass13(base,fullMass13(occ,dep(pl.terminal[j].mask,pool),pl.terminal[j].ori));
        sum+=(Z)w*f[j];
    }
    return sum;
}
static Z dotSplit13(int slot,int r,Q pool,const Q*m,const int*o,const Plan&pl,const I*f,vector<Z>& fm){
    fill(fm.begin(),fm.end(),-1);Q frozen=ALL^pool;Z sum=0;int loc[24],l=0;
    for(Q v=pool;v;v^=low(v))loc[l++]=first(v);
    for(U j=0;j<pl.states[r].size();j++){
        auto v=pl.states[r][j];Q ox=0,occ=0;Z exact=1;
        for(int a=0;a<r;a++){
            int x=(v.old>>(4*a))&15;Q y=1u<<loc[x];exact*=gap13(y,occ);
            if(weighted13)exact*=E13[pl.b-r+a][loc[x]];
            occ|=y;ox|=1u<<x;
        }
        Z w=weighted13?(ceil13(MS13*exact,pow13(WK13,r))):exact;
        if(fm[ox]==-1)fm[ox]=frozenMass13(slot,m,o,occ);
        w=combineMass13(w,fm[ox]);
        w=combineMass13(w,prefixMass13(occ|frozen,dep(v.p.mask,pool),v.p.ori));
        sum+=(Z)w*f[j];
    }
    return sum;
}
static void checkDotBound13(int b,I vmax){
    // Full/split masses partition literal classical preference words.
    // Every normalized full factor <= (5/4)^4/(1/4)<10; at most 3
    // such blocks in large jobs (B<=3), partial old/new factors together
    // <= (5/4)^4<3. Every nonzero unscaled factor >=1/4, so the <=8
    // ceilings inflate the product by <2 at MS=65536. 8192 is conservative.
    assert(B<=3&&maxb<=4&&n<=17);
    cpp_int total=1;for(int j=0;j<t;j++)total*=n;
    if(weighted13)total*=cpp_int(MS13)*8192*rawBound13(b,b-1,vmax);
    else {for(int j=0;j<b-1;j++)total*=n;total*=vmax;}
    assert(total<(cpp_int(1)<<126));
}
static string printZ13(Z x){
    if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;
    while(x){s.push_back('0'+x%10);x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;
}
