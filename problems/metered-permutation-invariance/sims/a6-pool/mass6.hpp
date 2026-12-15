// Exact compressed classical masses for hierarchical within-block profiles.
struct MassRecord{U S=0;uint8_t loc[4]{},rad[4]{};int j=0,p=0;vector<uint32_t> v;
 int sig(U occ)const{assert(!(occ&S));U holes=ALL^(occ|S);int a=0,m=1;for(int k=0;k<j;k++){U after=holes&~((1u<<(loc[k]+1))-1);int h=after?first(after):n;int gap=min<int>(rad[k],h-loc[k]);assert(gap>=1);a+=(gap-1)*m;m*=rad[k];}return a;}
 const uint32_t* row(U occ)const{return v.data()+I(sig(occ))*p;}
};
vector<MassRecord> mass6[5][5];
I parkmass(U occ,int y){assert(!(occ>>y&1));U higher=(ALL^occ)&~((1u<<(y+1))-1);return (higher?first(higher):n)-y;}
void prepareMass(){bool use[5]{};for(int i=0;i<B;i++)use[nb[i]]=true;I entries=0;for(int b=1;b<=4;b++)if(use[b])for(int j=0;j<=b;j++){auto &v=mass6[b][j];v.resize(1u<<n);for(U S:submasks(n,j)){auto &r=v[S];r.S=S;r.j=j;r.p=codes(b,S,EL,ML).size();int k=0;for(U A=S;A;A^=bit(A))r.loc[k++]=first(A);int K=1;for(int i=0;i<j;i++){r.rad[i]=(i+1<j?r.loc[i+1]:n)-r.loc[i];K*=r.rad[i];}r.v.assign(I(K)*r.p,0);entries+=r.v.size();vector<array<uint8_t,4>> ords;vector<int> ids;int a[4]={0,1,2,3};do{array<uint8_t,4> order{};C raw=0;for(int i=0;i<j;i++){order[i]=r.loc[a[i]];raw|=C(i)<<(4*a[i]);}auto[e,m]=detail6(S,EL,ML);ords.push_back(order);ids.push_back(codeid(b,S,EL,ML,canon(b,j,e,m,raw)));}while(next_permutation(a,a+j));for(int u=0;u<K;u++){int c=u;U holes=0;for(int i=0;i<j;i++){int g=c%r.rad[i]+1;c/=r.rad[i];if(g<r.rad[i])holes|=1u<<(r.loc[i]+g);}for(int i=0;i<(int)ords.size();i++){U occ=ALL^(S|holes);I w=1;for(int z=0;z<j;z++){int y=ords[i][z];w*=parkmass(occ,y);occ|=1u<<y;}assert(w<=UINT32_MAX-r.v[I(u)*r.p+ids[i]]);r.v[I(u)*r.p+ids[i]]+=w;}}}}printf("MASS_TABLE entries=%llu\n",(unsigned long long)entries);}
// All precomputation for one fixed pair of frozen masks. In each reverse layer
// classical mass factors as ordered old suffix * frozen profile masses * new prefix.
struct DotFiber{int k=0,pa=0,pc1=0,b=0;vector<uint32_t> fac[5];vector<C> oi[5];vector<const uint32_t*> ma,mc;vector<U> olds;vector<I> frozen;
 // The active factors depend on the union of frozen masks, not its partition.
 void preparePool(const Plan&p,U pool,U F){b=p.b;k=p.k;ma.assign(1u<<k,nullptr);mc.assign(1u<<k,nullptr);frozen.resize(1u<<k);olds.clear();vector<bool> seen(1u<<k);for(int r=0;r<b;r++){auto &s=p.st[r];fac[r].resize(s.size());oi[r].resize(s.size());for(int j=0;j<(int)s.size();j++){U old=maskof(s[j].old,r),O=_pdep_u32(old,pool);oi[r][j]=old;if(!seen[old]){seen[old]=true;olds.push_back(old);}U S=_pdep_u32(s[j].S,pool);int id=codeid(b,S,EL,ML,s[j].code);I w=mass6[b][b-r][S].row(O|F)[id];U occ=0;for(int z=0;z<r;z++){int y=first(_pdep_u32(1u<<((s[j].old>>(4*z))&15),pool));w*=parkmass(occ,y);occ|=1u<<y;}assert(w<=UINT32_MAX);fac[r][j]=w;}}}
 void prepareFrozen(U pool,U A,U Cc,int ba,int bc){pa=np[ba][A];pc1=np[bc][Cc];for(U old:olds){U O=_pdep_u32(old,pool);ma[old]=mass6[ba][ba][A].row(O);mc[old]=mass6[bc][bc][Cc].row(O|A);}}
 void set(int ia,int ic){for(U O:olds)frozen[O]=I(ma[O][ia])*mc[O][ic];}
 Z dot(int r,const I*v){Z sum=0;for(int j=0;j<(int)fac[r].size();j++)sum+=Z(v[j])*fac[r][j]*frozen[oi[r][j]];return sum;}
};
string printz(Z v){string s;do{s+=char('0'+v%10);v/=10;}while(v);reverse(s.begin(),s.end());return s;}
