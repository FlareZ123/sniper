#define main rank6_enumerator_main
#include "rank6_enumerate_leaf.cpp"
#undef main

void check(vector<Mask> a,int q){
  Search s; s.p=a.size();s.q=q;s.m=27;s.t=7;s.D=0;
  for(Mask r:a)s.D=max(s.D,pc(r));s.CD=6;
  s.packs[0]={0};int edges=0;
  for(int i=0;i<s.p;i++){
    s.rows[i]=a[i];edges+=pc(a[i]);
    assert(s.extend_pack(s.packs[i],a[i],s.packs[i+1]));
    for(Mask v=a[i];v;v&=v-1){int j=ctz(v);s.cols[j]|=1u<<i;s.cd[j]++;}
  }
  assert(edges==27);for(int j=0;j<q;j++)assert(s.cd[j]>0);
  assert(s.leaf_extension(s.p));
  printf("LEAF-EXAMPLE %d %d %d PASS\n",s.p,s.q,edges);
}
int main(){
  check({31,99,165,201,42,76,134,1},8);
  check({31,99,165,201,44,70,138,1},8);
  vector<Mask> fano(10);
  for(int p=1;p<=7;p++)for(int l=1;l<=7;l++)if((pc(p&l)&1)==0)fano[p-1]|=1u<<(l-1);
  for(int i=0;i<3;i++){fano[i]|=1u<<(7+i);fano[7+i]=1u<<i;}
  check(fano,10);
}
