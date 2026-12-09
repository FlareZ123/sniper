using Bits=array<uint64_t,10>;
uint16_t ad[625][625],mu[5][625],neg[625],prline[625],tr[625][625];
uint8_t st[625][625];
array<array<int,22>,125> hm;
vector<int> bmask;
vector<vector<array<int,3>>> tclasses;
bool domain_ready=false;
void bitset_add(Bits&b,int x){b[x/64]|=1ull<<(x%64);}
bool bitset_has(Bits const&b,int x){return (b[x/64]>>(x%64))&1;}
bool bitset_inter(Bits const&a,Bits const&b){for(int i=0;i<10;i++)if(a[i]&b[i])return true;return false;}
Bits bitset_shift(Bits const&a,int z){Bits b{};for(int i=0;i<10;i++){uint64_t w=a[i];while(w){int x=i*64+__builtin_ctzll(w);bitset_add(b,ad[x][z]);w&=w-1;}}return b;}
Bits bitset_or(Bits a,Bits const&b){for(int i=0;i<10;i++)a[i]|=b[i];return a;}
int bitset_size(Bits const&a){int s=0;for(auto w:a)s+=__builtin_popcountll(w);return s;}
void domain_init(){
 if(domain_ready)return;domain_ready=true;
 for(int a=0;a<625;a++){
 for(int k=0;k<5;k++)mu[k][a]=code(scale(vec[a],k));
 neg[a]=mu[4][a];if(a)for(int z:vec[a])if(z){prline[a]=mu[inv[z]][a];break;}
 for(int b=0;b<625;b++)ad[a][b]=code(add(vec[a],vec[b]));
 }
 for(int a=1;a<625;a++){
 int k=0;while(!vec[a][k])k++;
 for(int v=0;v<625;v++){int s=mod(vec[v][k]*inv[vec[a][k]]);st[a][v]=s;int base=ad[v][mu[mod(-s)][a]],t=0,m=1;for(int i=0;i<4;i++)if(i!=k){t+=m*vec[base][i];m*=5;}tr[a][v]=t;}
 }
 for(int t=0;t<125;t++){V x=vec[t];int k=0;hm[t][k++]=1;
 for(int i=0;i<3;i++)for(int j=i;j<3;j++)hm[t][k++]=mod(x[i]*x[j]);
 for(int i=0;i<3;i++)for(int j=i;j<3;j++)for(int l=j;l<3;l++)for(int m=l;m<3;m++)hm[t][k++]=mod(x[i]*x[j]*x[l]*x[m]);
 if(k!=22)abort();}
 for(int m=0;m<4096;m++){int b=0;for(int i=0;i<12;i++)if(m>>i&1)b^=i+4;if(!b)bmask.push_back(m);}
 vector<int> dual;for(int w=0;w<16;w++){int d=0;for(int i=0;i<12;i++)if(__builtin_parity(w&(i+4)))d|=1<<i;dual.push_back(d);}
 vector<bool> seen(4096);
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){
 int m=(1<<i)|(1<<j)|(1<<k);if(seen[m])continue;
 vector<array<int,3>> cl;
 for(int d:dual){int n=m^d;if(__builtin_popcount((unsigned)n)!=3)continue;
 array<int,3> z{};int h=0;for(int r=0;r<12;r++)if(n>>r&1)z[h++]=r;cl.push_back(z);seen[n]=true;}
 tclasses.push_back(cl);
 }
 if(bmask.size()!=256||tclasses.size()!=116)abort();
}
array<int,4> canonical_c(array<V,12>const&y){
 array<int,4>best{625,625,625,625};
 for(int sw=0;sw<2;sw++)for(int fa=0;fa<2;fa++)for(int fb=0;fb<2;fb++){
 int p[4]={2*sw+fa,2*sw+1-fa,2*(1-sw)+fb,2*(1-sw)+1-fb};
 array<int,4> z;
 for(int i=0;i<4;i++){V v;for(int k=0;k<4;k++)v[k]=y[8+(i^(2*(fa^fb)))][p[k]];z[i]=code(v);}
 if(z[0]>z[1])swap(z[0],z[1]);if(z[2]>z[3])swap(z[2],z[3]);
 if(z[0]!=z[1])best=min(best,z);
 }
 return best;
}
struct FiberDomain {
 array<int,625> Q{};
 vector<pair<int,int>> points;array<int,12>Y{};int mid=0;array<vector<int>,12>otherPoints;
 array<vector<vector<pair<int,int>>>,12> eqs;
 vector<int> A;
 int interp=0;
 uint64_t typetests=0, typepass=0;
 array<int,625> allowedTypes{};
 int S=0;
 Bits forbidden{},support{};
 bool fullspan;
 FiberDomain(T const&t,V const&l,array<V,12>const&y){
 domain_init();
 int ys[12];
 for(int i=0;i<12;i++)ys[i]=code(y[i]),mid=ad[mid][mu[3][ys[i]]],S=ad[S][neg[ys[i]]];
 for(int i=0;i<12;i++)Y[i]=ys[i];
 for(int mask=0;mask<4096;mask++){int b=0,v=mid;for(int i=0;i<12;i++)if(mask>>i&1)b^=i+4,v=ad[v][neg[ys[i]]];if(b>=4)otherPoints[b-4].push_back(v);}
 for(int v=0;v<625;v++){int s=eval(t,vec[v],vec[v],vec[v]);for(int i=0;i<4;i++)s+=l[i]*vec[v][i];Q[v]=mod(s);}
 for(int v=0;v<625;v++)if(Q[v])bitset_add(support,ad[v][mu[3][S]]);
 // only the genuine q support must be attained by subset sums
 for(int m:bmask){int v=mid;for(int i=0;i<12;i++)if(m>>i&1)v=ad[v][neg[ys[i]]];
 points.push_back({v,m==0?1:0});
 if(m!=0&&m!=4095)bitset_add(forbidden,ad[v][mu[3][S]]);
 }
 // 61 avoiding classes for each type; alternating fourth differences of P
 for(int g=0;g<12;g++){
 for(auto&cl:tclasses){bool avoid=true;for(auto j:cl)for(int k:j)if(k==g)avoid=false;if(!avoid)continue;
 vector<pair<int,int>> terms;for(auto j:cl){int r[4]={ys[g],ys[j[0]],ys[j[1]],ys[j[2]]};
 for(int m=0;m<16;m++){int v=0;for(int i=0;i<4;i++)if(m>>i&1)v=ad[v][r[i]];terms.push_back({v,__builtin_parity((unsigned)m)?4:1});}}
 // aggregate repeated terms for speed
 sort(terms.begin(),terms.end());vector<pair<int,int>> z;
 for(auto [v,c]:terms){if(z.size()&&z.back().first==v)z.back().second=mod(z.back().second+c);else z.push_back({v,c});}
 z.erase(remove_if(z.begin(),z.end(),[](auto p){return !p.second;}),z.end());eqs[g].push_back(z);
 }
 if(eqs[g].size()!=61)abort();
 }
 if(bitset_has(forbidden,0)||bitset_has(forbidden,S))abort();
 }
 int pzero(int a,int v)const{
 // P0 along a-line, value zero where pivot coordinate vanishes.
 int s=st[a][v],base=ad[v][mu[mod(-s)][a]],r=0;
 for(int k=0;k<s;k++)r+=Q[ad[base][mu[mod(k+3)][a]]];
 return mod(r);
 }
 void run(){
 for(int a=1;a<625;a++){
 if(a==S||bitset_has(forbidden,a)||bitset_has(forbidden,ad[S][neg[a]]))continue;
 int h=mu[3][a];array<int,125> values;values.fill(-1);bool ok=true;
 for(auto [v,r]:points){int w=ad[v][h],u=tr[a][w],u2=mu[4][u]; // u encoded in first 3 coords
 int k=mod(r-pzero(a,w));if((values[u]>=0&&values[u]!=k)||(values[u2]>=0&&values[u2]!=k)){ok=false;break;}values[u]=values[u2]=k;}
 if(!ok)continue;
 Lin<22> L;
 for(int u=0;u<125;u++)if(values[u]>=0){array<int,23> row{};copy(hm[u].begin(),hm[u].end(),row.begin());row[22]=values[u];if(!L.insert(row)){ok=false;break;}}
 if(!ok)continue;interp++;
 // Q's entire finite difference has already been imposed. Test all quartic constraints.
 for(int g=0;g<12;g++){typetests++;auto K=L;
 for(auto&eq:eqs[g]){array<int,23> row{};row[22]=3;for(auto [v,c]:eq){int u=tr[a][v];row[22]-=c*pzero(a,v);for(int j=0;j<22;j++)row[j]+=c*hm[u][j];}if(!K.insert(row))break;}
 if(K.ok){typepass++;allowedTypes[a]|=1<<g;}
 }
 if(allowedTypes[a])A.push_back(a);
 }
 }
};

array<array<int,46>,625> ev46;
void init_even(){
 for(int n=0;n<625;n++){V x=vec[n];int k=0;ev46[n][k++]=1;
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)ev46[n][k++]=mod(x[i]*x[j]);
 for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int l=j;l<4;l++)for(int m=l;m<4;m++)ev46[n][k++]=mod(x[i]*x[j]*x[l]*x[m]);
 if(k!=46)abort();}
}

bool endpoint_legal(int x,int y,int g,FiberDomain const&D){
 if(!x||!y)return false;
 if(prline[x]==prline[y]&&x!=y)return false;
 for(int k=0;k<12;k++){
 int z=D.Y[k];if(x==neg[z]||y==neg[z])return false;
 if(k/4==g/4&&((prline[x]==prline[z]&&x!=z)||(prline[y]==prline[z]&&y!=z)))return false;
 }return true;
}
bool actual_endpoint_possible(int a,int g,Lin<46>const&L,FiberDomain const&D){
 int h=mu[3][a];int one=ad[D.mid][h],none=neg[one];
 // Testing one selected endpoint suffices by evenness and complement.
 vector<int>pts;for(int v:D.otherPoints[g])pts.push_back(ad[v][h]);
 sort(pts.begin(),pts.end());pts.erase(unique(pts.begin(),pts.end()),pts.end());
 for(int x=1;x<625;x++){int y=ad[a][neg[x]];if(x>y||!endpoint_legal(x,y,g,D))continue;
 bool ok=true;for(int v:pts){int w=ad[v][neg[x]];if(w==one||w==none){ok=false;break;}}
 if(!ok)continue;
 auto K=L;array<bool,625>seen{};
 for(int v:pts){int w=ad[v][neg[x]],u=min(w,int(neg[w]));if(seen[u])continue;seen[u]=true;
 array<int,47>r{};copy(ev46[u].begin(),ev46[u].end(),r.begin());
 if(!K.insert(r)){ok=false;break;}}
 if(ok)return true;
 }
 return false;
}

void run_relaxed(FiberDomain&D,bool endpoints=false){
 array<Lin<46>,12> extras;
 for(int g=0;g<12;g++){
 for(auto &eq:D.eqs[g]){array<int,47>r{};r[46]=3;for(auto [v,c]:eq)for(int j=0;j<46;j++)r[j]+=c*ev46[v][j];if(!extras[g].insert(r))break;}
 }
 for(int a=1;a<625;a++){
 if(a==D.S||bitset_has(D.forbidden,a)||bitset_has(D.forbidden,ad[D.S][neg[a]]))continue;
 int h=mu[3][a];array<int,625>val;val.fill(-1);bool ok=true;
 for(auto [v,r]:D.points){int w=ad[v][h],u=min(w,int(neg[w]));if(val[u]>=0&&val[u]!=r){ok=false;break;}val[u]=r;}
 if(!ok)continue;
 Lin<46>L;
 for(int u=0;u<625;u++)if(val[u]>=0){array<int,47>r{};copy(ev46[u].begin(),ev46[u].end(),r.begin());r[46]=val[u];if(!L.insert(r)){ok=false;break;}}
 if(!ok)continue;D.interp++;
 for(int g=0;g<12;g++){
 if(!extras[g].ok)continue;D.typetests++;
 auto K=L;for(int j=0;j<46;j++)if(extras[g].used[j]&&!K.insert(extras[g].b[j]))break;
 if(K.ok&&(!endpoints||actual_endpoint_possible(a,g,K,D))){D.typepass++;D.allowedTypes[a]|=1<<g;}
 }
 if(D.allowedTypes[a])D.A.push_back(a);
 }
}

struct PairSearch{
 FiberDomain &D;
 vector<int> A;
 vector<Bits> ban,banEarly;
 vector<vector<int>> next;
 vector<array<Bits,14>> reach;
 array<int,625>cnt{};
 array<uint64_t,14>visit{};
 vector<int>chosen;
 uint64_t survivors=0;
 int supportCount;bool exact=true;
 PairSearch(FiberDomain&d,bool ex=true):D(d),A(d.A),supportCount(bitset_size(d.support)),exact(ex){}
 void run(){
 int n=A.size();ban.resize(n);banEarly.resize(n);next.resize(n);reach.resize(n+1);bitset_add(reach[n][0],0);
 for(int i=n-1;i>=0;i--){reach[i]=reach[i+1];for(int j=1;j<=13;j++)reach[i][j]=bitset_or(reach[i][j],bitset_shift(reach[i][j-1],A[i]));}
 for(int i=0;i<n;i++){int a=A[i],na=neg[a];ban[i]=bitset_shift(D.forbidden,na);bitset_add(ban[i],na);banEarly[i]=ban[i];bitset_add(banEarly[i],ad[D.S][na]);for(int j=i;j<n;j++){int b=ad[a][A[j]];if(b&&b!=D.S&&!bitset_has(D.forbidden,b))next[i].push_back(j);}}
 vector<int> I(n);for(int i=0;i<n;i++)I[i]=i;
 Bits b{};bitset_add(b,0);dfs(0,b,0,I);
 }
 void dfs(int depth,Bits const&b,int sum,vector<int>const&I){
 visit[depth]++;int left=13-depth;
 if(left==0){if(sum==D.S){ // check exact signed coefficient function (stronger than subset support)
 array<int,625> q{};q[0]=1;for(int a:chosen){auto old=q;for(int v=0;v<625;v++)q[v]=mod(old[v]-old[ad[v][neg[a]]]);}
 for(int v=0;v<625;v++)if(exact&&q[v]!=D.Q[ad[v][neg[mu[3][D.S]]]])return;
 survivors++;cerr<<"ACTUAL PAIR PRODUCT ";for(int a:chosen)cerr<<a<<",";cerr<<"\n";
 }return;}
 if(I.empty()||!bitset_has(reach[I[0]][left],ad[D.S][neg[sum]]))return;
 if((uint64_t)bitset_size(b)*(1ull<<left)<(uint64_t)supportCount)return;
 vector<int>good;array<bool,625>lines{};int cap=0;
 for(int i:I){int a=A[i],l=prline[a];if(cnt[l]==4||bitset_inter(b,left==1?ban[i]:banEarly[i]))continue;good.push_back(i);if(!lines[l])lines[l]=true,cap+=4-cnt[l];}
 if(cap<left)return;
 if(left==1){int a=ad[D.S][neg[sum]];auto it=lower_bound(A.begin(),A.end(),a);if(it==A.end()||*it!=a||!binary_search(good.begin(),good.end(),int(it-A.begin())))return;chosen.push_back(a);dfs(13,bitset_or(b,bitset_shift(b,a)),D.S,{});chosen.pop_back();return;}
 for(int i:good){int a=A[i],l=prline[a];if(!bitset_has(reach[i][left],ad[D.S][neg[sum]]))break;
 vector<int>rem;set_intersection(good.begin(),good.end(),next[i].begin(),next[i].end(),back_inserter(rem));
 cnt[l]++;chosen.push_back(a);dfs(depth+1,bitset_or(b,bitset_shift(b,a)),ad[sum][a],rem);chosen.pop_back();cnt[l]--;
 }
 }
};


